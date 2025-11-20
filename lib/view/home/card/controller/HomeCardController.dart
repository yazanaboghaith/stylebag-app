import 'dart:convert';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'package:stylebag/model/Cards.dart';
import 'package:stylebag/model/Products.dart';
import 'package:stylebag/view/const/Url.dart';

class HomeCardController with ChangeNotifier {
  String? token;
  bool isLoading = false;
  List<Cards> cards = [];
  List<Products> cartProducts = [];
  int userId;

  HomeCardController({required this.userId});

  final String apiAddToCard = "${AppApi.url}${AppApi.addtocard}";
  final String apiCards = "${AppApi.url}${AppApi.getallcarts}";

  Future<void> getCards() async {
    isLoading = true;
    notifyListeners();

    SharedPreferences prefs = await SharedPreferences.getInstance();
    token = prefs.getString('token');
    if (token == null) return;

    try {
      final response = await http.get(
        Uri.parse(apiCards),
        headers: {
          "Authorization": "Bearer $token",
          "Accept": "application/json",
        },
      );

      if (response.statusCode == 200) {
        List<dynamic> jsonData = json.decode(response.body);
        cards = jsonData.map((jsonItem) => Cards.fromJson(jsonItem)).toList();
      } else {
        print("فشل جلب البيانات: ${response.statusCode}");
      }
    } catch (e) {
      print("حدث خطأ: $e");
    }

    isLoading = false;
    notifyListeners();
  }

  void addToCart(Products product) {
    final index = cartProducts.indexWhere((p) => p.id == product.id);
    if (index < 0) {
      cartProducts.add(product);
    }
    notifyListeners();
  }

  void clearCart() {
    cartProducts.clear();
    notifyListeners();
  }

  Future<void> submitCart() async {
    if (cartProducts.isEmpty) return;

    isLoading = true;
    notifyListeners();

    final body = {
      "id": Random().nextInt(1000000),
      "userId": userId,
      "products": cartProducts
          .map(
            (p) => {
              "id": p.id,
              "title": p.title,
              "price": p.price,
              "description": p.description,
              "category": p.category,
              "image": p.image,
            },
          )
          .toList(),
    };

    try {
      final response = await http.post(
        Uri.parse(apiAddToCard),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(body),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        print("${response.body}");
        clearCart();
      } else {
        print("${response.statusCode} ${response.body}");
      }
    } catch (e) {
      print("$e");
    }

    isLoading = false;
    notifyListeners();
  }
}

import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:stylebag/model/Products.dart';
import 'package:stylebag/view/const/Url.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class Homecontroller with ChangeNotifier {
  String? token;
  bool isloading = false;
  List<Products> product = [];
  final String apiproducts = "${AppApi.url}${AppApi.getallproduct}";

  Future<void> getproducts() async {
    isloading = true;
    notifyListeners();

    SharedPreferences prefs = await SharedPreferences.getInstance();
    token = prefs.getString('token');
    notifyListeners();

    try {
      final response = await http.get(
        Uri.parse(apiproducts),
        headers: {
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        product = data.map((e) => Products.fromJson(e)).toList();

        isloading = false;
        notifyListeners();
      } else {
        isloading = false;
        debugPrint("Error");
        print("${response.statusCode}");
        notifyListeners();
      }
    } catch (e) {
      isloading = false;
      debugPrint("Exception");
      print("${e}");
      notifyListeners();
    }
  }
}

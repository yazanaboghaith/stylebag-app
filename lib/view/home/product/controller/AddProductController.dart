import 'dart:io';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:stylebag/view/const/Colors.dart';
import 'package:stylebag/view/const/Url.dart';
import 'package:http/http.dart' as http;

class Addproductcontroller with ChangeNotifier {
  String? token;
  bool isloading = false;
  final String apiaddproducts = "${AppApi.url}${AppApi.addProduct}";

  final TextEditingController titleController = TextEditingController();
  final TextEditingController priceController = TextEditingController();
  final TextEditingController descController = TextEditingController();
  final TextEditingController categoryController = TextEditingController();

  File? selectedImage;
  int? id;

  Future<void> addProduct(BuildContext context) async {
    isloading = true;
    notifyListeners();

    SharedPreferences prefs = await SharedPreferences.getInstance();
    token = prefs.getString('token');
    if (token == null) return;

    var request = http.MultipartRequest('POST', Uri.parse(apiaddproducts));

    request.headers.addAll({
      "Authorization": "Bearer $token",
      "Accept": "application/json",
    });

    request.fields['id'] = id.toString();
    request.fields['title'] = titleController.text;
    request.fields['price'] = priceController.text;
    request.fields['description'] = descController.text;
    request.fields['category'] = categoryController.text;

    if (selectedImage != null) {
      request.files.add(
        await http.MultipartFile.fromPath('image', selectedImage!.path),
      );
    }

    try {
      var response = await request.send();
      var resBody = await response.stream.bytesToString();

      if (response.statusCode == 200 || response.statusCode == 201) {
        print("تم الإضافة بنجاح: $resBody");
        titleController.clear();
        priceController.clear();
        descController.clear();
        categoryController.clear();
        selectedImage = null;
        notifyListeners();
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Center(child: Text("حدث خطأ ما", style: K14TextBlackBold)),
            backgroundColor: KSecondreyColor,
            duration: Duration(seconds: 3),
          ),
        );
        print("فشل الإضافة: ${response.statusCode} $resBody");
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Center(child: Text("حدث خطأ ما", style: K14TextBlackBold)),
          backgroundColor: KSecondreyColor,
          duration: Duration(seconds: 3),
        ),
      );
      print("حدث خطأ: $e");
    }

    isloading = false;
    notifyListeners();
  }
}

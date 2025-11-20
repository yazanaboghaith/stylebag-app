import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:page_transition/page_transition.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:stylebag/view/auth/login/LogIn.dart';
import 'package:stylebag/view/const/Url.dart';
import 'package:stylebag/view/const/Colors.dart';
import 'package:stylebag/view/home/home/Home.dart';

class LogIncontroller with ChangeNotifier {
  bool isloading = false;
  String? token;

  TextEditingController usernamecontroller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();
  final String apilogin = "${AppApi.url}${AppApi.login}";
  Future<bool> isConnectedToInternet() async {
    try {
      final result = await http.get(Uri.parse('https://www.google.com'));
      return result.statusCode == 200;
    } on SocketException catch (_) {
      return false;
    }
  }

  Future<void> login(BuildContext context) async {
    isloading = true;
    notifyListeners();
    try {
      final response = await http.post(
        Uri.parse(apilogin),
        headers: {
          // 'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: {
          'username': usernamecontroller.text,
          'password': passwordcontroller.text,
        },
      );
      print("username : ${usernamecontroller.text}");
      print("password : ${passwordcontroller.text}");
      print("api url : $apilogin");
      if (response.statusCode == 201) {
        final data = jsonDecode(response.body);

        token = data['token'];

        SharedPreferences prefs = await SharedPreferences.getInstance();
        await prefs.setString('token', token!);
        await prefs.setBool('isLogged', true);
        print("token user: $token");
        Navigator.pushReplacement(
          context,
          PageTransition(type: PageTransitionType.fade, child: Home()),
        );
        usernamecontroller.clear();
        passwordcontroller.clear();
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Center(
              child: Text(
                "حدث خطأ يرجى المحاولة لاحقا",
                style: K14TextBlackBold,
              ),
            ),
            backgroundColor: KSecondreyColor,
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Center(child: Text("حدث خطأ", style: K14TextBlackBold)),
          backgroundColor: KSecondreyColor,
        ),
      );

      print("Error : $e");
    } finally {
      isloading = false;
      notifyListeners();
    }
  }

  Future<void> Logout(BuildContext context) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.clear();
      if (context.mounted) {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(
            builder: (context) => ChangeNotifierProvider(
              create: (context) => LogIncontroller(),
              builder: (context, child) => LogIn(),
            ),
          ),
          (route) => false,
        );
      }
    } catch (e) {
      log(" خطأ أثناء تسجيل الخروج $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Center(child: Text("حدث خطأ", style: K14TextBlackBold)),
          backgroundColor: KSecondreyColor,
        ),
      );
    } finally {
      isloading = false;
      notifyListeners();
    }
  }
}

import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:stylebag/view/auth/login/controller/LogInController.dart';
import 'package:stylebag/view/const/Colors.dart';
import 'package:stylebag/view/home/home/Home.dart';

class LogIn extends StatefulWidget {
  const LogIn({super.key});

  @override
  State<LogIn> createState() => _LogInState();
}

class _LogInState extends State<LogIn> {
  bool _isPasswordVisible = false;
  String? token;
  @override
  void initState() {
    checktoken();
    super.initState();
  }

  Future<void> checktoken() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    token = prefs.getString('token');
    if (token!.isEmpty) {
      return;
    } else {
      Navigator.pushReplacement(
        context,
        PageTransition(type: PageTransitionType.fade, child: Home()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;

    return SafeArea(
      child: Scaffold(
        body: Stack(
          children: [
            ClipPath(
              clipper: CurvedClipper(),
              child: Container(height: height * 0.5, color: KPrimareyColor),
            ),
            SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(height: height * 0.1),
                  SizedBox(
                    height: height * 0.2,
                    width: width * 0.3,
                    child: Image.asset(
                      'assets/login.png',
                      fit: BoxFit.cover,
                      color: KSecondreyColor,
                    ),
                  ),
                  SizedBox(height: height * 0.02),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 35),
                    child: Card(
                      elevation: 6,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(20.0),
                        child: Consumer<LogIncontroller>(
                          builder: (context, controller, child) {
                            return Form(
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Material(
                                    elevation: 8,

                                    shadowColor: Colors.grey.withOpacity(0.5),
                                    borderRadius: BorderRadius.circular(15),
                                    child: TextFormField(
                                      controller: controller.usernamecontroller,
                                      keyboardType: TextInputType.text,
                                      decoration: InputDecoration(
                                        hintText: "اسم المستخدم",
                                        hintStyle: K14TextBlack,
                                        suffixIcon: Icon(
                                          Icons.person,
                                          color: KSecondreyColor,
                                        ),
                                        enabledBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(
                                            10,
                                          ),
                                          borderSide: BorderSide(
                                            color: KPrimareyColor,
                                            width: 0.5,
                                          ),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(
                                            10,
                                          ),
                                          borderSide: BorderSide(
                                            width: 0.5,
                                            color: KPrimareyColor,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: height * 0.03),
                                  Material(
                                    elevation: 8,
                                    shadowColor: Colors.grey.withOpacity(0.5),
                                    borderRadius: BorderRadius.circular(15),
                                    child: TextFormField(
                                      obscureText: !_isPasswordVisible,
                                      obscuringCharacter: '*',
                                      controller: controller.passwordcontroller,
                                      decoration: InputDecoration(
                                        hintText: "كلمة المرور",
                                        hintStyle: K14TextBlack,

                                        suffixIcon: IconButton(
                                          icon: Icon(
                                            _isPasswordVisible
                                                ? Icons.lock_open
                                                : Icons.lock_outline,
                                            color: KSecondreyColor,
                                          ),
                                          onPressed: () {
                                            setState(() {
                                              _isPasswordVisible =
                                                  !_isPasswordVisible;
                                            });
                                          },
                                        ),
                                        enabledBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(
                                            10,
                                          ),
                                          borderSide: BorderSide(
                                            color: KPrimareyColor,
                                            width: 0.5,
                                          ),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(
                                            10,
                                          ),
                                          borderSide: BorderSide(
                                            width: 0.5,
                                            color: KPrimareyColor,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: height * 0.05),
                                  GestureDetector(
                                    onTap: () async {
                                      await controller.login(context);
                                    },
                                    child: Container(
                                      height: height * 0.06,
                                      width: width * 0.5,
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                          color: KPrimareyColor,
                                        ),
                                        borderRadius: BorderRadius.circular(15),
                                        color: KPrimareyColor,
                                      ),
                                      child: controller.isloading
                                          ? Center(
                                              child:
                                                  CircularProgressIndicator(),
                                            )
                                          : Center(
                                              child: Text(
                                                "تسجيل دخول",
                                                style: K14TextBlackBold,
                                              ),
                                            ),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: height * 0.02),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CurvedClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    path.lineTo(0, size.height - 80);
    path.quadraticBezierTo(
      size.width / 4,
      size.height,
      size.width / 2,
      size.height - 80,
    );
    path.quadraticBezierTo(
      size.width * 3 / 4,
      size.height - 160,
      size.width,
      size.height - 80,
    );

    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

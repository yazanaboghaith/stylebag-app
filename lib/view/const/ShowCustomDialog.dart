import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:stylebag/view/auth/login/LogIn.dart';
import 'package:stylebag/view/auth/login/controller/LogInController.dart';
import 'package:stylebag/view/const/Colors.dart';

void ShowCustomDialog({required BuildContext context}) {
  showDialog(
    context: context,
    builder: (context) {
      final controller = Provider.of<LogIncontroller>(context, listen: false);
      return Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: Column(
            children: [
              Icon(Icons.info_outline, color: KPrimareyColor, size: 50),
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Text(
                  "تسجيل الخروج",
                  style: K16TextBlackBold,
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Text(
                  "هل أنت متأكد من عملية تسجيل الخروج؟",
                  textAlign: TextAlign.center,
                  style: K14TextBlackBold,
                ),
              ),
            ],
          ),
          actions: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 10, right: 10),
                  child: GestureDetector(
                    onTap: () async {
                      SharedPreferences prefs =
                          await SharedPreferences.getInstance();
                      controller.token = prefs.getString("token");

                      // أغلق الديالوج أولاً
                      Navigator.of(context, rootNavigator: true).pop();

                      if (controller.token != null &&
                          controller.token!.isNotEmpty) {
                        await controller.Logout(context);
                        await prefs.remove("token");

                        // مسح جميع صفحات الـ Navigator ثم الانتقال للوج إن
                        Future.microtask(() {
                          Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(builder: (_) => LogIn()),
                            (route) => false,
                          );
                        });
                      } else {
                        Future.microtask(() {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                "حدث خطأ",
                                style: K14TextBlackBold,
                                textAlign: TextAlign.center,
                              ),
                              backgroundColor: Colors.red.shade300,
                            ),
                          );
                        });
                      }
                    },

                    child: Material(
                      elevation: 8,
                      shadowColor: Colors.grey.withOpacity(0.5),
                      borderRadius: BorderRadius.circular(15),
                      child: Container(
                        height: MediaQuery.of(context).size.height * 0.07,
                        width: MediaQuery.of(context).size.width * 0.27,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          color: KPrimareyColor,
                        ),
                        child: Center(
                          child: Text("تأكيد", style: K14TextBlackBold),
                        ),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(left: 10, right: 10),
                  child: GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Material(
                      elevation: 8,
                      shadowColor: Colors.grey.withOpacity(0.5),
                      borderRadius: BorderRadius.circular(15),
                      child: Container(
                        height: MediaQuery.of(context).size.height * 0.07,
                        width: MediaQuery.of(context).size.width * 0.27,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(color: KPrimareyColor, width: 0.5),
                        ),
                        child: Center(
                          child: Text("رجوع", style: K14TextBlackBold),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    },
  );
}

import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';
import 'package:stylebag/view/const/Colors.dart';
import 'package:stylebag/view/const/ShowCustomDialog.dart';
import 'package:stylebag/view/home/product/AddProduct.dart';

class CustomDrawer extends StatefulWidget {
  const CustomDrawer({Key? key});

  @override
  State<CustomDrawer> createState() => _CustomDrawerState();
}

class _CustomDrawerState extends State<CustomDrawer> {
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;

    return SizedBox(
      width: width * 0.6,
      child: Drawer(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: height * 0.03),
              Center(
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Material(
                      borderRadius: BorderRadius.all(Radius.circular(80)),
                      elevation: 8,
                      child: CircleAvatar(
                        backgroundColor: Colors.transparent,
                        maxRadius: 70,
                        backgroundImage:
                            AssetImage("assets/login.png") as ImageProvider,
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.only(right: 12, left: 5, top: 40),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.shopping_bag_outlined,
                      color: KPrimareyColor,
                      size: 25,
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          PageTransition(
                            child: AddProduct(),
                            type: PageTransitionType.fade,
                          ),
                        );
                      },
                      child: Text("إضافة منتج", style: K14TextBlack),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.only(right: 12, left: 5),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.logout_outlined,
                      color: KPrimareyColor,
                      size: 25,
                    ),
                    TextButton(
                      onPressed: () {
                        ShowCustomDialog(context: context);
                      },
                      child: Text("تسجيل الخروج", style: K14TextBlack),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

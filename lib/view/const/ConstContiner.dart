import 'package:flutter/material.dart';
import 'package:stylebag/view/const/Colors.dart';

// ignore: must_be_immutable
class ContinerHome extends StatelessWidget {
  ContinerHome({
    super.key,
    required this.imagepath,
    required this.name,
    required this.price,
  });
  String imagepath;
  String name;
  double price;
  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Material(
      elevation: 2,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        height: height * 0.22,
        width: width * 0.4,
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
        child: Column(
          children: [
            SizedBox(
              height: height * 0.13,
              width: width,
              child: Image.network(imagepath, fit: BoxFit.contain),
            ),
            Divider(color: KPrimareyColor, thickness: 0.5),
            Text(
              name,
              style: K14TextBlack,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            Text("$price", style: K14TextBlack),
          ],
        ),
      ),
    );
  }
}

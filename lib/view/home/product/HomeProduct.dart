import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:stylebag/model/Products.dart';
import 'package:stylebag/view/const/Colors.dart';
import 'package:stylebag/view/home/card/controller/HomeCardController.dart';

class HomeProduct extends StatefulWidget {
  const HomeProduct({super.key, required this.products});
  final Products products;

  @override
  State<HomeProduct> createState() => _HomeProductState();
}

class _HomeProductState extends State<HomeProduct> {
  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    final cartController = context.read<HomeCardController>();

    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text("الصنف", style: K14TextBlackBold),
          centerTitle: true,
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: height * 0.25,
                  width: width,
                  child: Image.network(
                    widget.products.image,
                    fit: BoxFit.contain,
                  ),
                ),
                SizedBox(height: height * 0.02),
                Divider(
                  color: KSecondreyColor,
                  endIndent: 22,
                  indent: 22,
                  thickness: 2,
                ),
                Row(
                  children: [
                    Text("الاسم :", style: K14TextBlackBold),
                    SizedBox(width: width * 0.02),
                    Expanded(
                      child: Text(
                        "${widget.products.title}",
                        style: K14TextBlack,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: height * 0.02),
                Row(
                  children: [
                    Text("السعر :", style: K14TextBlackBold),
                    SizedBox(width: 4),
                    Text("${widget.products.price}", style: K14TextBlack),
                  ],
                ),
                SizedBox(height: height * 0.02),
                Row(
                  children: [
                    Text("الفئة :", style: K14TextBlackBold),
                    SizedBox(width: 4),
                    Text(
                      "${widget.products.category}",
                      overflow: TextOverflow.ellipsis,
                      style: K14TextBlack,
                    ),
                  ],
                ),
                SizedBox(height: height * 0.02),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Row(
                      children: [
                        Text("التقييم :", style: K14TextBlackBold),
                        SizedBox(width: 4),
                        Text(
                          "${widget.products.rating.rate}",
                          style: K14TextBlack,
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Text("العدد :", style: K14TextBlackBold),
                        SizedBox(width: 4),
                        Text(
                          "${widget.products.rating.count}",
                          style: K14TextBlack,
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: height * 0.02),
                Row(
                  children: [
                    Text("الوصف :", style: K14TextBlackBold),
                    SizedBox(width: width * 0.02),
                    Expanded(
                      child: Text(
                        "${widget.products.description}",
                        style: K14TextBlack,
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: height * 0.2),
                Center(
                  child: GestureDetector(
                    onTap: () async {
                      cartController.addToCart(widget.products);
                      await cartController.submitCart();
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Center(
                            child: Text(
                              "تمت إضافة المنتج إلى السلة بنجاح",
                              style: K14TextBlackBold,
                            ),
                          ),
                          backgroundColor: KPrimareyColor,
                        ),
                      );
                    },
                    child: Container(
                      width: width * 0.6,
                      height: height * 0.05,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: KPrimareyColor,
                      ),
                      child: Center(
                        child: Text("اضافة الى السلة", style: K14TextBlackBold),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

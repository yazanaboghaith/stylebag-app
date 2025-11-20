import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';
import 'package:provider/provider.dart';
import 'package:stylebag/view/const/Colors.dart';
import 'package:stylebag/view/const/ConstContiner.dart';
import 'package:stylebag/model/Products.dart';
import 'package:stylebag/view/drawer/CustomDrawer.dart';
import 'package:stylebag/view/home/card/HomeCard.dart';
import 'package:stylebag/view/home/product/HomeProduct.dart';
import 'package:stylebag/view/home/home/controller/HomeController.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  Map<String, List<Products>> groupedProducts = {};

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  void groupByCategory(List<Products> products) {
    groupedProducts.clear();
    for (var p in products) {
      if (!groupedProducts.containsKey(p.category)) {
        groupedProducts[p.category] = [];
      }
      groupedProducts[p.category]!.add(p);
    }
    setState(() {});
  }

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final controller = context.read<Homecontroller>();

      controller.getproducts().then((_) {
        groupByCategory(controller.product);
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<Homecontroller>();
    double height = MediaQuery.of(context).size.height;

    return SafeArea(
      child: Scaffold(
        key: _scaffoldKey,
        drawer: CustomDrawer(),
        appBar: AppBar(
          actions: [
            IconButton(
              onPressed: () {
                
                Navigator.push(
                  context,
                  PageTransition(
                    type: PageTransitionType.fade,
                    child: HomeCard(),
                  ),
                );
              },
              icon: Icon(Icons.shopping_bag_outlined),
            ),
          ],
          title: Text("الصفحة الرئيسية", style: K16TextBlackBold),
          centerTitle: true,
        ),

        body: controller.isloading
            ? Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: groupedProducts.keys.map((category) {
                      final items = groupedProducts[category]!;
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("$category :", style: K16TextBlackBold),
                          SizedBox(height: height * 0.02),
                          SizedBox(
                            height: height * 0.22,
                            child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              itemCount: items.length,
                              itemBuilder: (context, index) {
                                final p = items[index];
                                return Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: GestureDetector(
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        PageTransition(
                                          type: PageTransitionType.fade,
                                          child: HomeProduct(products: p),
                                        ),
                                      );
                                    },
                                    child: ContinerHome(
                                      imagepath: p.image,
                                      name: p.title,
                                      price: p.price,
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                          SizedBox(height: height * 0.03),
                        ],
                      );
                    }).toList(),
                  ),
                ),
              ),
      ),
    );
  }
}

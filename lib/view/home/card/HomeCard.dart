import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:stylebag/view/const/Colors.dart';
import 'package:stylebag/view/home/card/controller/HomeCardController.dart';

class HomeCard extends StatefulWidget {
  const HomeCard({super.key});

  @override
  State<HomeCard> createState() => _HomeCardState();
}

class _HomeCardState extends State<HomeCard> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final controller = context.read<HomeCardController>();
      controller.getCards();
    });
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<HomeCardController>();
    final height = MediaQuery.of(context).size.height;

    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text("السلة", style: K16TextBlackBold),
          centerTitle: true,
        ),
        body: controller.isLoading
            ? Center(child: CircularProgressIndicator())
            : controller.cards.isEmpty
            ? Center(child: Text("لا توجد بيانات", style: K16TextBlackBold))
            : ListView.builder(
                padding: const EdgeInsets.all(8.0),
                itemCount: controller.cards.length,
                itemBuilder: (context, index) {
                  final card = controller.cards[index];
                  return Card(
                    elevation: 4,
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "التاريخ: ${card.date.toString().split(' ')[0]}",
                            style: K14TextBlack,
                          ),
                          SizedBox(height: height * 0.01),

                          Text("الاصناف:", style: K16TextBlackBold),
                          SizedBox(height: height * 0.01),

                          Column(
                            children: card.products.map((p) {
                              return Container(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 8,
                                  horizontal: 12,
                                ),
                                margin: const EdgeInsets.symmetric(vertical: 4),
                                decoration: BoxDecoration(
                                  color: Colors.grey[100],
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      "رقم الصنف: ${p.productId}",
                                      style: K14TextBlack,
                                    ),
                                    Text(
                                      "العدد: ${p.quantity}",
                                      style: K14TextBlack,
                                    ),
                                  ],
                                ),
                              );
                            }).toList(),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }
}

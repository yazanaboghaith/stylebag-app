import 'dart:io';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:stylebag/view/const/Colors.dart';
import 'package:stylebag/view/home/product/controller/AddProductController.dart';

class AddProduct extends StatefulWidget {
  const AddProduct({super.key});

  @override
  State<AddProduct> createState() => _AddProductState();
}

class _AddProductState extends State<AddProduct> {
  File? selectedImage;

  Future<void> pickImage() async {
    final ImagePicker picker = ImagePicker();

    showModalBottomSheet(
      context: context,
      builder: (context) {
        return SizedBox(
          height: 150,
          child: Column(
            children: [
              ListTile(
                leading: const Icon(Icons.photo),
                title: Text("اختر من الاستديو", style: K14TextBlackBold),
                onTap: () async {
                  final XFile? image = await picker.pickImage(
                    source: ImageSource.gallery,
                  );
                  if (image != null) {
                    setState(() {
                      selectedImage = File(image.path);
                    });
                  }
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: const Icon(Icons.camera_alt),
                title: Text("التقاط صورة", style: K14TextBlackBold),
                onTap: () async {
                  final XFile? image = await picker.pickImage(
                    source: ImageSource.camera,
                  );
                  if (image != null) {
                    setState(() {
                      selectedImage = File(image.path);
                    });
                  }
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Widget buildTextField(
    String title,
    TextEditingController controller,
    int maxLines,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: K14TextBlackBold),
          SizedBox(height: MediaQuery.of(context).size.height * 0.01),
          TextField(
            controller: controller,
            maxLines: maxLines,
            decoration: InputDecoration(
              hintText: "$title",
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 12,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ],
      ),
    );
  }

  int generateId() {
    return Random().nextInt(1000000);
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<Addproductcontroller>();
    final height = MediaQuery.of(context).size.height;

    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text("إضافة منتج", style: K14TextBlackBold),
          centerTitle: true,
        ),
        body: controller.isloading
            ? Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    buildTextField(
                      "اسم المنتج:",
                      controller.titleController,
                      1,
                    ),
                    buildTextField("السعر:", controller.priceController, 1),
                    buildTextField("الوصف:", controller.descController, 4),
                    buildTextField(
                      "اسم الفئة:",
                      controller.categoryController,
                      1,
                    ),
                    SizedBox(height: height * 0.04),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 15),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("الصورة", style: K14TextBlackBold),
                          SizedBox(height: height * 0.04),
                          GestureDetector(
                            onTap: pickImage,
                            child: Container(
                              height: 170,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: KPrimareyColor),
                              ),
                              child: selectedImage == null
                                  ? Center(
                                      child: Text(
                                        "اضغط لاختيار صورة",
                                        style: TextStyle(color: Colors.grey),
                                      ),
                                    )
                                  : ClipRRect(
                                      borderRadius: BorderRadius.circular(12),
                                      child: Image.file(
                                        selectedImage!,
                                        width: double.infinity,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: height * 0.04),

                    Center(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: KPrimareyColor,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 30,
                            vertical: 12,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: () async {
                          if (controller.titleController.text.isEmpty ||
                              controller.priceController.text.isEmpty ||
                              controller.descController.text.isEmpty ||
                              controller.categoryController.text.isEmpty ||
                              selectedImage == null) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Center(
                                  child: Text(
                                    "الرجاء تعبئة جميع الحقول وإضافة صورة",
                                    style: K14TextBlackBold,
                                  ),
                                ),
                                backgroundColor: KSecondreyColor,
                                duration: Duration(seconds: 3),
                              ),
                            );
                            return;
                          }

                          controller.id = generateId();

                          controller.selectedImage = selectedImage;

                          await controller.addProduct(context);
                        },

                        child: Text("إضافة منتج", style: K16TextBlackBold),
                      ),
                    ),

                    SizedBox(height: height * 0.05),
                  ],
                ),
              ),
      ),
    );
  }
}

import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'package:stylebag/view/auth/login/controller/LogInController.dart';
import 'package:stylebag/view/home/card/controller/HomeCardController.dart';
import 'package:stylebag/view/home/product/controller/AddProductController.dart';
import 'package:stylebag/view/home/home/controller/HomeController.dart';

List<SingleChildWidget> listProviders = [
  ChangeNotifierProvider(create: (_) => LogIncontroller()),
  ChangeNotifierProvider(create: (_) => Homecontroller()),
  ChangeNotifierProvider(create: (_) => Addproductcontroller()),
  ChangeNotifierProvider(create: (_) => HomeCardController(userId: 1)),
];

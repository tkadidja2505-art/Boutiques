import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'controllers/favoris_controller.dart';
import 'controllers/panier_controller.dart';
import 'controllers/product_controller.dart';
import 'screens/product_list_screen.dart';

void main() => runApp(const BoutiqueApp());

class BoutiqueApp extends StatelessWidget {
  const BoutiqueApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Boutique',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
      initialBinding: BindingsBuilder(() {
        Get.put(ProductController());
        Get.put(PanierController());
        Get.put(FavorisController());
      }),
      home: const ProductListScreen(),
    );
  }
}

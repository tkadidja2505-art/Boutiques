import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/favoris_controller.dart';
import '../controllers/panier_controller.dart';
import '../models/product.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key, required this.produit});

  final Product produit;

  @override
  Widget build(BuildContext context) {
    final favoris = Get.find<FavorisController>();
    final panier = Get.find<PanierController>();

    return Scaffold(
      appBar: AppBar(
        title: Text(produit.category),
        actions: [
          Obx(() => IconButton(
                icon: Icon(
                  favoris.estFavori(produit)
                      ? Icons.favorite
                      : Icons.favorite_border,
                  color: Colors.red,
                ),
                onPressed: () => favoris.basculer(produit),
              )),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            height: 280,
            color: Colors.white,
            padding: const EdgeInsets.all(16),
            child: Image.network(
              produit.image,
              fit: BoxFit.contain,
              errorBuilder: (_, __, ___) =>
                  const Icon(Icons.image_not_supported, size: 64),
            ),
          ),
          const SizedBox(height: 16),
          Text(produit.title,
              style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          Row(
            children: [
              Text(produit.prixFormate,
                  style: Theme.of(context)
                      .textTheme
                      .headlineSmall
                      ?.copyWith(fontWeight: FontWeight.bold)),
              const Spacer(),
              const Icon(Icons.star, color: Colors.amber),
              Text(' ${produit.rate.toStringAsFixed(1)} / 5'),
            ],
          ),
          const SizedBox(height: 16),
          Text(produit.description),
          const SizedBox(height: 24),
          FilledButton.icon(
            onPressed: () {
              panier.ajouter(produit);
              Get.snackbar('Panier', 'Produit ajouté au panier',
                  snackPosition: SnackPosition.BOTTOM,
                  duration: const Duration(seconds: 2));
            },
            icon: const Icon(Icons.add_shopping_cart),
            label: const Text('Ajouter au panier'),
          ),
        ],
      ),
    );
  }
}

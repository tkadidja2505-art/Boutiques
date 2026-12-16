import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/favoris_controller.dart';
import '../controllers/panier_controller.dart';
import '../controllers/product_controller.dart';
import '../widgets/carte_produit.dart';
import '../widgets/ecran_erreur.dart';
import 'panier_screen.dart';

class ProductListScreen extends StatelessWidget {
  const ProductListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final produits = Get.find<ProductController>();
    final favoris = Get.find<FavorisController>();
    final panier = Get.find<PanierController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Boutique'),
        actions: [
          Obx(() => IconButton(
                tooltip: 'Mes favoris',
                icon: Icon(favoris.seulementFavoris.value
                    ? Icons.favorite
                    : Icons.favorite_border),
                onPressed: () => favoris.seulementFavoris.toggle(),
              )),
          Obx(() => Badge(
                isLabelVisible: panier.nombreArticles > 0,
                label: Text('${panier.nombreArticles}'),
                child: IconButton(
                  tooltip: 'Panier',
                  icon: const Icon(Icons.shopping_cart_outlined),
                  onPressed: () => Get.to(() => const PanierScreen()),
                ),
              )),
          const SizedBox(width: 8),
        ],
      ),
      body: Obx(() {
        if (produits.enChargement.value && produits.produits.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }
        if (produits.erreur.value != null && produits.produits.isEmpty) {
          return EcranErreur(
            message: produits.erreur.value!,
            onRetry: produits.charger,
          );
        }

        var liste = produits.filtres;
        if (favoris.seulementFavoris.value) {
          liste = liste.where(favoris.estFavori).toList();
        }

        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 12, 12, 4),
              child: TextField(
                decoration: const InputDecoration(
                  hintText: 'Rechercher un produit',
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(),
                  isDense: true,
                ),
                onChanged: (v) => produits.recherche.value = v,
              ),
            ),
            SizedBox(
              height: 52,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 8),
                children: [
                  for (final c in produits.categories)
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 4, vertical: 8),
                      child: ChoiceChip(
                        label: Text(c),
                        selected: produits.categorie.value == c,
                        onSelected: (_) => produits.categorie.value = c,
                      ),
                    ),
                ],
              ),
            ),
            Expanded(
              child: RefreshIndicator(
                onRefresh: produits.charger,
                child: liste.isEmpty
                    ? ListView(children: const [
                        SizedBox(height: 120),
                        Center(child: Text('Aucun produit trouvé.')),
                      ])
                    : GridView.builder(
                        padding: const EdgeInsets.all(12),
                        gridDelegate:
                            const SliverGridDelegateWithMaxCrossAxisExtent(
                          maxCrossAxisExtent: 220,
                          childAspectRatio: 0.66,
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                        ),
                        itemCount: liste.length,
                        itemBuilder: (_, i) => CarteProduit(produit: liste[i]),
                      ),
              ),
            ),
          ],
        );
      }),
    );
  }
}

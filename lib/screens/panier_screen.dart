import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/panier_controller.dart';

class PanierScreen extends StatelessWidget {
  const PanierScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final panier = Get.find<PanierController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mon panier'),
        actions: [
          Obx(() => IconButton(
                tooltip: 'Vider le panier',
                icon: const Icon(Icons.delete_outline),
                onPressed: panier.lignes.isEmpty ? null : panier.vider,
              )),
        ],
      ),
      body: Obx(() {
        if (panier.lignes.isEmpty) {
          return const Center(child: Text('Ton panier est vide.'));
        }
        return Column(
          children: [
            Expanded(
              child: ListView.separated(
                itemCount: panier.lignes.length,
                separatorBuilder: (_, __) => const Divider(height: 1),
                itemBuilder: (_, i) {
                  final l = panier.lignes[i];
                  return Dismissible(
                    key: ValueKey(l.produit.id),
                    direction: DismissDirection.endToStart,
                    background: Container(
                      color: Colors.red,
                      alignment: Alignment.centerRight,
                      padding: const EdgeInsets.only(right: 16),
                      child: const Icon(Icons.delete, color: Colors.white),
                    ),
                    onDismissed: (_) => panier.retirer(l.produit),
                    child: ListTile(
                      leading: SizedBox(
                        width: 48,
                        child: Image.network(
                          l.produit.image,
                          fit: BoxFit.contain,
                          errorBuilder: (_, __, ___) =>
                              const Icon(Icons.image_not_supported),
                        ),
                      ),
                      title: Text(l.produit.title,
                          maxLines: 2, overflow: TextOverflow.ellipsis),
                      subtitle: Text(
                          '${l.produit.prixFormate} × ${l.quantite} = '
                          '${l.sousTotal.toStringAsFixed(2)} \$'),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.remove_circle_outline),
                            onPressed: () => panier.diminuer(l.produit),
                          ),
                          Text('${l.quantite}'),
                          IconButton(
                            icon: const Icon(Icons.add_circle_outline),
                            onPressed: () => panier.ajouter(l.produit),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Text('Total : ${panier.totalFormate}',
                        style: Theme.of(context).textTheme.titleLarge),
                    const Spacer(),
                    FilledButton(
                      onPressed: () {
                        panier.vider();
                        Get.back();
                        Get.snackbar('Commande', 'Commande validée, merci !',
                            snackPosition: SnackPosition.BOTTOM);
                      },
                      child: const Text('Commander'),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      }),
    );
  }
}

import 'package:get/get.dart';
import '../models/ligne_panier.dart';
import '../models/product.dart';

class PanierController extends GetxController {
  final lignes = <LignePanier>[].obs;

  int get nombreArticles => lignes.fold(0, (s, l) => s + l.quantite);

  double get total => lignes.fold(0.0, (s, l) => s + l.sousTotal);

  String get totalFormate => '${total.toStringAsFixed(2)} \$';

  int _index(Product p) => lignes.indexWhere((l) => l.produit.id == p.id);

  void ajouter(Product p) {
    final i = _index(p);
    if (i == -1) {
      lignes.add(LignePanier(produit: p));
    } else {
      lignes[i] = lignes[i].copyWith(quantite: lignes[i].quantite + 1);
    }
  }

  void diminuer(Product p) {
    final i = _index(p);
    if (i == -1) return;
    if (lignes[i].quantite <= 1) {
      lignes.removeAt(i);
    } else {
      lignes[i] = lignes[i].copyWith(quantite: lignes[i].quantite - 1);
    }
  }

  void retirer(Product p) => lignes.removeWhere((l) => l.produit.id == p.id);

  void vider() => lignes.clear();
}

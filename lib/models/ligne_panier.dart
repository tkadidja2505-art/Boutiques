import 'product.dart';

class LignePanier {
  final Product produit;
  final int quantite;

  const LignePanier({required this.produit, this.quantite = 1});

  double get sousTotal => produit.price * quantite;

  LignePanier copyWith({int? quantite}) =>
      LignePanier(produit: produit, quantite: quantite ?? this.quantite);
}

import 'dart:convert';

import 'package:boutique/controllers/favoris_controller.dart';
import 'package:boutique/controllers/panier_controller.dart';
import 'package:boutique/models/product.dart';
import 'package:boutique/services/product_api.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

const _p1 = Product(
    id: 1, title: 'A', price: 10.5, category: 'c', image: '', rate: 4);
const _p2 = Product(
    id: 2, title: 'B', price: 4, category: 'c', image: '', rate: 3);

void main() {
  test('Product.fromJson gère un rating absent', () {
    final p = Product.fromJson({
      'id': 1,
      'title': 'T',
      'price': 5,
      'category': 'c',
      'image': 'i',
    });
    expect(p.price, 5.0);
    expect(p.rate, 0);
    expect(p.prixFormate, '5.00 \$');
  });

  test('Panier : ajout, quantité, total, suppression', () {
    final c = PanierController();
    c.ajouter(_p1);
    c.ajouter(_p1);
    c.ajouter(_p2);
    expect(c.nombreArticles, 3);
    expect(c.total, 25.0);
    c.diminuer(_p2);
    expect(c.lignes.length, 1);
    c.retirer(_p1);
    expect(c.lignes, isEmpty);
  });

  test('Favoris : basculer', () {
    final f = FavorisController();
    f.basculer(_p1);
    expect(f.estFavori(_p1), true);
    f.basculer(_p1);
    expect(f.estFavori(_p1), false);
  });

  test('ProductApi : succès et erreur HTTP', () async {
    final ok = ProductApi(
        client: MockClient((_) async => http.Response(
            jsonEncode([
              {
                'id': 1,
                'title': 'T',
                'price': 1.5,
                'category': 'c',
                'image': 'i',
                'rating': {'rate': 4.2}
              }
            ]),
            200)));
    expect((await ok.fetchAll()).single.rate, 4.2);

    final ko =
        ProductApi(client: MockClient((_) async => http.Response('', 500)));
    expect(ko.fetchAll(), throwsA(isA<ApiException>()));
  });
}

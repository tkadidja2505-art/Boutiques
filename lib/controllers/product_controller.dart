import 'dart:async';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import '../models/product.dart';
import '../services/product_api.dart';

class ProductController extends GetxController {
  ProductController({ProductApi? api}) : _api = api ?? ProductApi();

  final ProductApi _api;

  static const toutes = 'Toutes';

  final produits = <Product>[].obs;
  final enChargement = false.obs;
  final erreur = RxnString();
  final categorie = toutes.obs;
  final recherche = ''.obs;

  @override
  void onInit() {
    super.onInit();
    charger();
  }

  List<String> get categories =>
      [toutes, ...{...produits.map((p) => p.category)}];

  /// Produits filtrés par catégorie et par texte de recherche.
  List<Product> get filtres {
    final q = recherche.value.trim().toLowerCase();
    return produits.where((p) {
      final okCat = categorie.value == toutes || p.category == categorie.value;
      final okTexte = q.isEmpty || p.title.toLowerCase().contains(q);
      return okCat && okTexte;
    }).toList();
  }

  Future<void> charger() async {
    enChargement.value = true;
    erreur.value = null;
    try {
      produits.assignAll(await _api.fetchAll());
    } on TimeoutException {
      erreur.value = 'Le serveur met trop de temps à répondre.';
    } on ApiException catch (e) {
      erreur.value = e.message;
    } on http.ClientException {
      erreur.value = 'Impossible de se connecter. Vérifie ta connexion Internet.';
    } on FormatException {
      erreur.value = 'Réponse du serveur invalide.';
    } catch (e) {
      erreur.value = 'Une erreur est survenue : $e';
    } finally {
      enChargement.value = false;
    }
  }
}

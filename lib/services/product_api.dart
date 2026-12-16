import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product.dart';

/// Erreur renvoyée quand le serveur répond avec un code différent de 200.
class ApiException implements Exception {
  ApiException(this.message);
  final String message;

  @override
  String toString() => message;
}

class ProductApi {
  ProductApi({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;

  static final _base = Uri.parse('https://fakestoreapi.com/products');

  static const _delai = Duration(seconds: 10);

  Future<List<Product>> fetchAll() async {
    final rep = await _client.get(_base).timeout(_delai);

    if (rep.statusCode != 200) {
      throw ApiException('Erreur serveur (${rep.statusCode})');
    }

    final List<dynamic> data = jsonDecode(rep.body);

    return data
        .map((j) => Product.fromJson(j as Map<String, dynamic>))
        .toList();
  }
}

import 'package:get/get.dart';
import '../models/product.dart';

class FavorisController extends GetxController {
  final ids = <int>{}.obs;
  final seulementFavoris = false.obs;

  bool estFavori(Product p) => ids.contains(p.id);

  void basculer(Product p) {
    if (!ids.remove(p.id)) ids.add(p.id);
  }
}

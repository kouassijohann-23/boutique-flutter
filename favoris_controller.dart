import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FavorisController extends GetxController {
  final ids = <int>{}.obs;

  bool estFavori(int id) => ids.contains(id);
  int get nombre => ids.length;

  void basculer(int id) {
    if (!ids.remove(id)) ids.add(id);
  }

  @override
  void onInit() {
    super.onInit();
    _charger();
    ever(ids, (_) => _sauvegarder());
  }

  Future<void> _charger() async {
    final prefs = await SharedPreferences.getInstance();
    ids.assignAll(
      (prefs.getStringList('favoris') ?? [])
          .map(int.parse)
          .toSet(),
    );
  }

  Future<void> _sauvegarder() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      'favoris',
      ids.map((id) => id.toString()).toList(),
    );
  }
}

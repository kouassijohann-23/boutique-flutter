import 'dart:convert';

import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/ligne_panier.dart';
import '../models/product.dart';

class PanierController extends GetxController {
  final lignes = <LignePanier>[].obs;

  int get nombre =>
      lignes.fold<int>(0, (n, ligne) => n + ligne.quantite);

  double get total => lignes.fold<double>(
        0,
        (somme, ligne) =>
            somme + ligne.produit.price * ligne.quantite,
      );

  void ajouter(Product produit) {
    final i =
        lignes.indexWhere((ligne) => ligne.produit.id == produit.id);
    if (i < 0) {
      lignes.add(LignePanier(produit, 1));
    } else {
      lignes[i] = lignes[i].avec(lignes[i].quantite + 1);
    }
  }

  void retirer(Product produit) {
    final i =
        lignes.indexWhere((ligne) => ligne.produit.id == produit.id);
    if (i < 0) return;
    final q = lignes[i].quantite - 1;
    if (q == 0) {
      lignes.removeAt(i);
    } else {
      lignes[i] = lignes[i].avec(q);
    }
  }

  void vider() => lignes.clear();

  @override
  void onInit() {
    super.onInit();
    _charger();
    ever(lignes, (_) => _sauvegarder());
  }

  Future<void> _charger() async {
    final prefs = await SharedPreferences.getInstance();
    final donnees = prefs.getString('panier');
    if (donnees == null) return;
    final liste = jsonDecode(donnees) as List<dynamic>;
    lignes.assignAll(
      liste
          .map((j) =>
              LignePanier.fromJson(j as Map<String, dynamic>))
          .toList(),
    );
  }

  Future<void> _sauvegarder() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      'panier',
      jsonEncode(lignes.map((ligne) => ligne.toJson()).toList()),
    );
  }
}

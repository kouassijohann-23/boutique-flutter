import 'package:boutique/controllers/panier_controller.dart';
import 'package:boutique/models/product.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const sac = Product(
    id: 1,
    title: 'Sac',
    price: 35,
    category: 'bags',
    image: '',
    rate: 4.5,
  );

  test('ajouter deux fois donne une quantité de 2', () {
    final panier = PanierController();
    panier.ajouter(sac);
    panier.ajouter(sac);

    expect(panier.lignes.single.quantite, 2);
    expect(panier.total, 70.0);
  });

  test('retirer la dernière unité supprime la ligne', () {
    final panier = PanierController()..ajouter(sac);
    panier.retirer(sac);

    expect(panier.lignes, isEmpty);
  });
}

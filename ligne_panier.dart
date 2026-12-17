import 'product.dart';

class LignePanier {
  const LignePanier(this.produit, this.quantite);

  final Product produit;
  final int quantite;

  LignePanier avec(int q) => LignePanier(produit, q);

  Map<String, dynamic> toJson() => {
        'produit': produit.toJson(),
        'quantite': quantite,
      };

  factory LignePanier.fromJson(Map<String, dynamic> json) {
    return LignePanier(
      Product.fromJson(json['produit'] as Map<String, dynamic>),
      json['quantite'] as int,
    );
  }
}

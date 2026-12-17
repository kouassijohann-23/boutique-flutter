import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/favoris_controller.dart';
import '../controllers/panier_controller.dart';
import '../controllers/product_controller.dart';
import '../widgets/carte_produit.dart';
import '../widgets/ecran_erreur.dart';
import 'panier_screen.dart';

class ProductListScreen extends StatelessWidget {
  const ProductListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final produits = Get.find<ProductController>();
    final favoris = Get.find<FavorisController>();
    final panier = Get.find<PanierController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Boutique'),
        actions: [
          Obx(() => Badge(
                label: Text('${favoris.nombre}'),
                isLabelVisible: favoris.nombre > 0,
                child: const Icon(Icons.favorite),
              )),
          Obx(() => IconButton(
                onPressed: () => Get.to(() => const PanierScreen()),
                icon: Badge(
                  label: Text('${panier.nombre}'),
                  isLabelVisible: panier.nombre > 0,
                  child: const Icon(Icons.shopping_cart),
                ),
              )),
          const SizedBox(width: 8),
        ],
      ),
      body: Obx(() {
        if (produits.chargement.value &&
            produits.produits.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }
        final erreur = produits.erreur.value;
        if (erreur != null && produits.produits.isEmpty) {
          return EcranErreur(
            message: erreur,
            onRetry: produits.rafraichir,
          );
        }
        return RefreshIndicator(
          onRefresh: produits.rafraichir,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    '${produits.produits.length} produits',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: produits.produits.length,
                  itemBuilder: (_, i) => CarteProduit(
                    key: ValueKey(produits.produits[i].id),
                    produit: produits.produits[i],
                  ),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}

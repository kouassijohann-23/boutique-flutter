import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/panier_controller.dart';
import '../models/product.dart';
import '../services/product_api.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({super.key, required this.id});

  final int id;

  @override
  State<DetailScreen> createState() => _DetailState();
}

class _DetailState extends State<DetailScreen> {
  Product? _produit;

  @override
  void initState() {
    super.initState();
    _charger();
  }

  Future<void> _charger() async {
    final produit =
        await Get.find<ProductApi>().fetchOne(widget.id);
    if (!mounted) return;
    setState(() => _produit = produit);
  }

  @override
  Widget build(BuildContext context) {
    final produit = _produit;
    return Scaffold(
      appBar: AppBar(title: const Text('Détail')),
      body: produit == null
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Image.network(
                  produit.image,
                  height: 220,
                  fit: BoxFit.contain,
                ),
                const SizedBox(height: 16),
                Text(
                  produit.title,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 8),
                Text(
                    'Prix : ${produit.price.toStringAsFixed(2)} \$'),
                Text('Note : ${produit.rate} / 5'),
                const SizedBox(height: 16),
                FilledButton.icon(
                  onPressed: () {
                    Get.find<PanierController>().ajouter(produit);
                    Get.snackbar('Panier', 'Produit ajouté');
                  },
                  icon: const Icon(Icons.add_shopping_cart),
                  label: const Text('Ajouter au panier'),
                ),
              ],
            ),
    );
  }
}

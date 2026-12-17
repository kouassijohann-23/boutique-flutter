import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/panier_controller.dart';

class PanierScreen extends StatelessWidget {
  const PanierScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final panier = Get.find<PanierController>();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mon panier'),
        actions: [
          TextButton(
            onPressed: panier.vider,
            child: const Text('Commander'),
          ),
        ],
      ),
      body: Obx(() => ListView(
            children: [
              for (final ligne in panier.lignes)
                ListTile(
                  title: Text(
                    ligne.produit.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  subtitle: Text(
                    '${ligne.quantite} × '
                    '${ligne.produit.price.toStringAsFixed(2)} \$',
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.remove),
                        onPressed: () => panier.retirer(ligne.produit),
                      ),
                      IconButton(
                        icon: const Icon(Icons.add),
                        onPressed: () => panier.ajouter(ligne.produit),
                      ),
                    ],
                  ),
                ),
            ],
          )),
      bottomNavigationBar: Obx(() => Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              'Total : ${panier.total.toStringAsFixed(2)} \$',
              style: Theme.of(context).textTheme.titleLarge,
            ),
          )),
    );
  }
}

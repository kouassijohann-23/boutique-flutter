# Application Boutique - Flutter GetX

## Étudiant

- Nom : KOUASSI KONAMBO JOHANN JUSTE CLERY
- Prénoms : JOHANN
- Filière : MIAGE L3
- Groupe : GROUPE 2
- GitHub : https://github.com/kouassijohann-23
- Dépôt : https://github.com/kouassijohann-23/boutique-flutter

## Projet

Application Flutter présentant une boutique utilisant une API REST avec GetX.

Fonctionnalités :

- affichage de 20 produits depuis Fake Store API ;
- détail d'un produit ;
- favoris persistants ;
- panier persistant ;
- ajout, retrait et vidage du panier ;
- chargement et gestion des erreurs ;
- tests unitaires du service API et du panier ;
- permission Internet pour Android.

## Structure

- `lib/models` : données Produit et LignePanier ;
- `lib/services` : appels HTTP ;
- `lib/controllers` : état GetX ;
- `lib/screens` : écrans ;
- `lib/widgets` : composants réutilisables ;
- `test` : tests automatisés.

## Exécution

```powershell
flutter pub get
flutter run
```

## Tests

```powershell
flutter analyze
flutter test
```

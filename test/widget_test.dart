import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:r_serrvice/constants/app_colors.dart';
import 'package:r_serrvice/main.dart';
import 'package:r_serrvice/pages/favorites_page.dart';
import 'package:r_serrvice/pages/home_page.dart';
import 'package:r_serrvice/pages/profile_page.dart';

void main() {
  // Charge la vraie police pour avoir les bonnes largeurs de texte
  setUpAll(() async {
    final font = FontLoader('Manrope')
      ..addFont(rootBundle.load('assets/fonts/Manrope-Variable.ttf'));
    await font.load();
  });

  testWidgets('La page Splash s\'affiche', (tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('R-service'), findsOneWidget);
    expect(find.text('Commencer mes achats'), findsOneWidget);
  });

  testWidgets('Le bouton du Splash ouvre l\'Onboarding', (tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.text('Commencer mes achats'));
    await tester.pumpAndSettle();

    expect(find.text('Des milliers de produits'), findsOneWidget);
    expect(find.text('Passer'), findsOneWidget);
    expect(find.text('Suivant'), findsOneWidget);
  });

  testWidgets('Suivant ouvre la page Connexion', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.text('Commencer mes achats'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Suivant'));
    await tester.pumpAndSettle();

    expect(find.text('Bon retour'), findsOneWidget);
    expect(find.text('Se connecter'), findsOneWidget);
  });

  testWidgets("Créer un compte ouvre l'Inscription puis retour", (
    tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.text('Commencer mes achats'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Suivant'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Créer un compte'));
    await tester.pumpAndSettle();
    expect(find.text("S'inscrire"), findsOneWidget);

    await tester.tap(find.text('Se connecter'));
    await tester.pumpAndSettle();
    expect(find.text('Bon retour'), findsOneWidget);
  });

  testWidgets("Mot de passe oublié s'ouvre depuis la Connexion", (
    tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.text('Commencer mes achats'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Suivant'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Mot de passe oublié ?'));
    await tester.pumpAndSettle();
    expect(find.text('Envoyer le code'), findsOneWidget);

    await tester.tap(find.text('Se connecter'));
    await tester.pumpAndSettle();
    expect(find.text('Bon retour'), findsOneWidget);
  });

  testWidgets('La Vérification mène à la Connexion', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.text('Commencer mes achats'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Suivant'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Mot de passe oublié ?'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Envoyer le code'));
    await tester.pumpAndSettle();
    expect(find.text('Vérification'), findsOneWidget);

    await tester.enterText(find.byType(TextField).first, '4');
    await tester.pump();
    expect(find.text('4'), findsOneWidget);

    await tester.tap(find.text('Réinitialiser le mot de passe'));
    await tester.pumpAndSettle();
    expect(find.text('Bon retour'), findsOneWidget);
  });

  testWidgets("Se connecter ouvre l'Accueil", (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.text('Commencer mes achats'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Suivant'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Se connecter'));
    await tester.pumpAndSettle();

    expect(find.text('Bonjour ! '), findsOneWidget);
    expect(find.text('Populaires'), findsOneWidget);
    expect(find.text('Accueil'), findsOneWidget);
  });

  testWidgets("S'inscrire ouvre l'Accueil", (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.text('Commencer mes achats'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Suivant'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Créer un compte'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text("S'inscrire"));
    await tester.pumpAndSettle();
    await tester.tap(find.text("S'inscrire"));
    await tester.pumpAndSettle();

    expect(find.text('Bonjour ! '), findsOneWidget);
  });

  testWidgets('La cloche ouvre les Notifications et Tout lire marche', (
    tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.text('Commencer mes achats'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Suivant'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Se connecter'));
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.notifications_none));
    await tester.pumpAndSettle();
    expect(find.text('Commande expédiée'), findsOneWidget);

    final unreadDot = find.byWidgetPredicate((widget) {
      if (widget is! Container || widget.decoration is! BoxDecoration) {
        return false;
      }
      final decoration = widget.decoration as BoxDecoration;
      return decoration.shape == BoxShape.circle &&
          decoration.color == AppColors.green;
    });
    expect(unreadDot, findsNWidgets(2));

    await tester.tap(find.text('Tout lire'));
    await tester.pump();
    expect(unreadDot, findsNothing);

    await tester.tap(find.byIcon(Icons.chevron_left));
    await tester.pumpAndSettle();
    expect(find.text('Bonjour ! '), findsOneWidget);
  });

  testWidgets('La barre de recherche ouvre la Recherche', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.text('Commencer mes achats'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Suivant'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Se connecter'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Rechercher un produit...'));
    await tester.pumpAndSettle();
    expect(find.text('Tendances'), findsOneWidget);
    expect(find.text('Résultats pour « écouteurs »'), findsOneWidget);

    // La croix du champ vide la recherche et cache les résultats
    await tester.tap(find.byIcon(Icons.close).first);
    await tester.pump();
    expect(find.text('Résultats pour « écouteurs »'), findsNothing);

    // Une croix de puce retire seulement cette recherche
    await tester.tap(find.byIcon(Icons.close).at(1));
    await tester.pump();
    expect(find.text('sneakers'), findsNothing);
    expect(find.text('montre'), findsOneWidget);

    await tester.tap(find.text('Effacer'));
    await tester.pump();
    expect(find.text('montre'), findsNothing);

    await tester.tap(find.byIcon(Icons.chevron_left));
    await tester.pumpAndSettle();
    expect(find.text('Bonjour ! '), findsOneWidget);
  });

  testWidgets('Du Panier à la Commande confirmée', (tester) async {
    await openPhone(tester, const HomePage());

    await tester.tap(find.byIcon(Icons.shopping_cart_outlined));
    await tester.pumpAndSettle();
    expect(find.text('4 articles'), findsOneWidget);
    expect(find.text('277,000 DT'), findsOneWidget);

    // Un article de plus change le total : (300 + 89) × 0,9 + 7
    await tester.tap(find.byIcon(Icons.add).first);
    await tester.pump();
    expect(find.text('357,100 DT'), findsOneWidget);

    await tester.tap(find.text('Passer la commande'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Express'));
    await tester.tap(find.text('Express'));
    await tester.pump();
    expect(find.text('362,100 DT'), findsOneWidget);

    await tester.tap(find.text('Continuer vers le paiement'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Payer 362,100 DT'));
    await tester.pumpAndSettle();
    expect(find.text('Commande confirmée !'), findsOneWidget);
    expect(find.text('362,100 DT'), findsOneWidget);

    await tester.tap(find.text('Suivre ma commande'));
    await tester.pumpAndSettle();
    expect(find.text('Suivi de commande'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.chevron_left));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Continuer mes achats'));
    await tester.pumpAndSettle();
    expect(find.text('Populaires'), findsOneWidget);
  });

  testWidgets('Catégories, liste filtrée puis détails', (tester) async {
    await openPhone(tester, const HomePage());

    await tester.tap(find.text('Catégories').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Électronique'));
    await tester.pumpAndSettle();
    expect(find.text('128 produits'), findsOneWidget);

    await tester.tap(find.text('Audio'));
    await tester.pump();
    expect(find.text('Montre connectée S3'), findsNothing);

    await tester.tap(find.text('Écouteurs sans fil Pro'));
    await tester.pumpAndSettle();
    expect(find.text('−31 %'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();
    expect(find.text('Ajouter · 178,000 DT'), findsOneWidget);
  });

  testWidgets('Le cœur retire un favori', (tester) async {
    await openPhone(tester, const FavoritesPage());
    expect(find.text('5 articles'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.favorite).first);
    await tester.pump();
    expect(find.text('Sneakers Urban blanches'), findsNothing);
    expect(find.text('4 articles'), findsOneWidget);
  });

  testWidgets('Le Profil ouvre les commandes et déconnecte', (tester) async {
    await openPhone(tester, const ProfilePage());

    await tester.tap(find.text('Mes commandes'));
    await tester.pumpAndSettle();
    expect(find.text('#RS-1042'), findsOneWidget);
    await tester.tap(find.text('Livrées'));
    await tester.pump();
    expect(find.text('#RS-1038'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.chevron_left));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Se déconnecter'));
    await tester.tap(find.text('Se déconnecter'));
    await tester.pumpAndSettle();
    expect(find.text('Bon retour'), findsOneWidget);
  });
}

// Ouvre une page à la taille d'un téléphone
Future<void> openPhone(WidgetTester tester, Widget page) async {
  tester.view.physicalSize = const Size(390, 844);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      theme: ThemeData(fontFamily: 'Manrope'),
      home: page,
    ),
  );
}

import 'package:boutique_telephone/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('navigation entre accueil, catalogue et détail', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MonApplication());

    expect(find.text('PhoneShop'), findsOneWidget);
    expect(find.text('Découvrez\nnos téléphones'), findsOneWidget);

    await tester.tap(find.text('Voir tous les téléphones'));
    await tester.pumpAndSettle();

    expect(find.text('Nos téléphones'), findsOneWidget);
    expect(find.text('iPhone 15'), findsOneWidget);

    await tester.tap(find.text('iPhone 15'));
    await tester.pumpAndSettle();

    expect(find.text('Détail du téléphone'), findsOneWidget);
    expect(find.text('128 Go'), findsOneWidget);
  });

  testWidgets('ouvre la page À propos depuis l’accueil', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MonApplication());

    await tester.tap(find.byTooltip('À propos'));
    await tester.pumpAndSettle();

    expect(find.text('Votre boutique de téléphones'), findsOneWidget);
    expect(find.text('+223 70 78 45 08'), findsOneWidget);
  });
}

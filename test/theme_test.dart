import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:theme_app/main.dart';

const Color kGold = Color(0xFFE0C64D);
const Color kDarkGreen = Color(0xFF2D494C);
const Color kSoftGreen = Color(0xFF8BA89A);
const Color kOffWhite = Color(0xFFECF2F0);

void main() {
  testWidgets('Le thème a la bonne couleur primaire', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    final theme = Theme.of(tester.element(find.byType(MaterialApp)));
    expect(theme.colorScheme.primary, kGold);
  });

  testWidgets('Le thème a la bonne couleur secondaire', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    final theme = Theme.of(tester.element(find.byType(MaterialApp)));
    expect(theme.colorScheme.secondary, kSoftGreen);
  });

  testWidgets('Le thème définit bien la couleur de l’AppBar', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    final theme = Theme.of(tester.element(find.byType(MaterialApp)));
    expect(theme.appBarTheme.backgroundColor, kDarkGreen);
  });

  testWidgets('Le thème définit bien la couleur de fond du Scaffold', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    final theme = Theme.of(tester.element(find.byType(MaterialApp)));
    expect(theme.scaffoldBackgroundColor, kOffWhite);
  });

  testWidgets('Le ElevatedButton utilise la couleur primaire', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    final theme = Theme.of(tester.element(find.byType(MaterialApp)));
    final buttonStyle = theme.elevatedButtonTheme.style!;
    final bgColor = buttonStyle.backgroundColor?.resolve({});
    expect(bgColor, kGold);
  });
}

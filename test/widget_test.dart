import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab07_08/app.dart';
import 'package:lab07_08/services/auth_service.dart';

void main() {
  testWidgets('Login -> Home flow', (WidgetTester tester) async {
    final authService = AuthService();
    await tester.pumpWidget(App(authService: authService));

    expect(find.text('Bienvenido'), findsOneWidget);
    expect(find.text('Iniciar Sesión'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField).first, 'test@email.com');
    await tester.enterText(find.byType(TextFormField).last, '123456');

    await tester.tap(find.text('Iniciar Sesión'));
    await tester.pumpAndSettle();

    expect(authService.isLoggedIn, true);
    expect(find.text('Hola, test'), findsOneWidget);
  });
}

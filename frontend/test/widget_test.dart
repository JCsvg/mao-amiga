import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:mao_amiga/app/app.dart';
import 'package:mao_amiga/shared/models/app_user.dart';
import 'package:mao_amiga/shared/services/auth_service.dart';

void main() {
  testWidgets('Login screen shows logo and form fields', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaoAmigaApp());
    // A splash screen anima por ~1.3s e navega para o Login após um pequeno
    // atraso; avança o relógio em passos pequenos para que a animação e o
    // `Future.delayed` da navegação sejam processados corretamente.
    for (var i = 0; i < 40; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
    await tester.pumpAndSettle();

    expect(find.byType(Image), findsOneWidget);
    expect(find.text('Acessar minha conta'), findsOneWidget);
    expect(find.byType(TextField), findsNWidgets(2));
    expect(find.text('Entrar'), findsOneWidget);
    expect(find.text('E-mail'), findsOneWidget);
  });

  testWidgets('AuthService validates mock accounts for both roles', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaoAmigaApp());
    // A splash screen anima por ~1.3s e navega para o Login após um pequeno
    // atraso; avança o relógio em passos pequenos para que a animação e o
    // `Future.delayed` da navegação sejam processados corretamente.
    for (var i = 0; i < 40; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
    await tester.pumpAndSettle();
    final service = AuthService();

    final wrongPassword = await service.authenticate('ong', 'senhaerrada');
    expect(wrongPassword, isNull);

    final ong = await service.authenticate('ong', '');
    expect(ong, isNotNull);
    expect(ong!.role, AppRole.ong);

    final usuario = await service.authenticate('user', '');
    expect(usuario, isNotNull);
    expect(usuario!.role, AppRole.usuario);
  });
}

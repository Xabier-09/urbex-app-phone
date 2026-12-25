import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:urbex_app_android/screens/chats_screen.dart';
import 'package:urbex_app_android/screens/user_search_screen.dart';

void main() {
  testWidgets('opens user search from Chats', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: ChatsScreen()));
    await tester.tap(find.byIcon(Icons.search_rounded).first);
    await tester.pumpAndSettle();

    expect(find.text('Buscar usuarios'), findsOneWidget);
    expect(
      find.text('Busca exploradores por nombre o @usuario'),
      findsOneWidget,
    );
  });

  testWidgets('requires at least two characters before searching', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: UserSearchScreen()));
    await tester.enterText(find.byType(TextField), 'a');
    await tester.pump();

    expect(
      find.text('Escribe al menos 2 caracteres para buscar'),
      findsOneWidget,
    );
  });
}

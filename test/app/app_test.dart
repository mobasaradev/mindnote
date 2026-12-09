import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mindnote/app/app.dart';
import 'package:mindnote/features/auth/presentation/auth_state_provider.dart';

void main() {
  testWidgets('signed-out user lands on the sign-in placeholder', (
    tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authStateProvider.overrideWith((ref) => Stream.value(false)),
        ],
        child: const MindNoteApp(),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Sign in is coming soon.'), findsOneWidget);
  });

  testWidgets('signed-in user lands on home', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authStateProvider.overrideWith((ref) => Stream.value(true)),
        ],
        child: const MindNoteApp(),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Your notes will appear here.'), findsOneWidget);
  });
}

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:norie_learning/core/account/norie_account_service.dart';
import 'package:norie_learning/features/account/presentation/account_screen.dart';

void main() {
  test('signed-out deletion never starts', () async {
    expect(await NorieAccountService.instance.deleteAccount('sample'), isNotNull);
  });

  testWidgets('only exact confirmation permits deletion and cancel is safe', (tester) async {
    bool? result;
    await tester.pumpWidget(MaterialApp(home: Builder(builder: (context) =>
        TextButton(onPressed: () async {
          result = await showDialog<bool>(context: context, builder: (_) =>
              const NorieDeleteAccountDialog(email: 'example@example.org'));
        }, child: const Text('Open')))));
    for (final accept in [false, true]) {
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();
      expect(find.textContaining('even if deletion stops early'), findsOneWidget);
      for (final value in ['', 'delete', 'DELETE ', 'DELETE']) {
        await tester.enterText(find.byType(TextField), value);
        await tester.pump();
        expect(tester.widget<FilledButton>(find.byType(FilledButton)).onPressed != null, value == 'DELETE');
      }
      await tester.tap(find.text(accept ? 'Delete' : 'Cancel'));
      await tester.pumpAndSettle();
      expect(result, accept);
    }
  });
}
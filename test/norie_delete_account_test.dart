import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:norie_learning/core/account/norie_account_service.dart';
import 'package:norie_learning/features/account/presentation/account_screen.dart';

void main() {
  testWidgets('delete stays disabled until DELETE is typed', (tester) async {
    bool? result;
    await tester.pumpWidget(MaterialApp(
      home: Builder(
        builder: (context) => TextButton(
          onPressed: () async {
            result = await showDialog<bool>(
              context: context,
              builder: (_) => const NorieDeleteAccountDialog(),
            );
          },
          child: const Text('open'),
        ),
      ),
    ));
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    FilledButton submit() => tester.widget<FilledButton>(
        find.byKey(const ValueKey('delete-account-submit')));

    expect(submit().onPressed, isNull);
    await tester.enterText(
        find.byKey(const ValueKey('delete-account-confirm')), 'delete it');
    await tester.pump();
    expect(submit().onPressed, isNull);

    await tester.enterText(
        find.byKey(const ValueKey('delete-account-confirm')), 'DELETE');
    await tester.pump();
    expect(submit().onPressed, isNotNull);

    await tester.tap(find.byKey(const ValueKey('delete-account-submit')));
    await tester.pumpAndSettle();
    expect(result, isTrue);
  });

  test('delete errors map to learner-facing messages', () {
    expect(
        NorieAccountService.deleteAccountErrorMessage(
            'staff_account_requires_admin'),
        contains('Contact support'));
    expect(NorieAccountService.deleteAccountErrorMessage('not_signed_in'),
        contains('Sign in again'));
    expect(NorieAccountService.deleteAccountErrorMessage(null),
        contains('try again'));
  });

  test('signed-out learners cannot call delete', () async {
    expect(await NorieAccountService.instance.deleteAccount(),
        'Sign in to delete your account.');
  });
}

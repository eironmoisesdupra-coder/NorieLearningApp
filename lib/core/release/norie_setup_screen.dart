import 'package:flutter/material.dart';

/// Read-only release information: this screen cannot grant roles or entitlements.
class NorieSetupScreen extends StatelessWidget {
  const NorieSetupScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Preview configuration')),
        body: ListView(padding: const EdgeInsets.all(16), children: const [
          Text(
              'Learning works offline. Optional services have separate setup requirements.'),
          SizedBox(height: 12),
          _SetupCard(
              title: 'Paid memberships',
              status: 'Billing unavailable',
              detail:
                  'Plan prices and benefits are proposals. Purchases and restore require platform billing, verified server receipts, approved renewal and refund terms, and guardian safeguards. No paid membership is activated by this preview.'),
          _SetupCard(
              title: 'Store release',
              status: 'Not certified — Preview downloads only',
              detail:
                  'Production Android and Windows signing, physical device tests, migration checks, published privacy policy, support contact, account deletion review, store graphics and content ratings remain pending. Automated tests do not replace these reviews.'),
          _SetupCard(
              title: 'Lessons',
              status: 'Bundled',
              detail:
                  'Science lessons ship inside the app and work offline. New lessons arrive with app updates.'),
        ]),
      );
}

class _SetupCard extends StatelessWidget {
  const _SetupCard(
      {required this.title, required this.status, required this.detail});
  final String title, status, detail;
  @override
  Widget build(BuildContext context) => Card(
      child: Padding(
          padding: const EdgeInsets.all(16),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            Text(status, style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(detail),
          ])));
}

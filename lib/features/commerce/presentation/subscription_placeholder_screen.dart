import 'package:flutter/material.dart';

import '../../../core/theme/norie_theme.dart';
import 'shop_sky.dart';
import '../domain/norie_membership.dart';
import 'norie_commerce_art.dart';

class SubscriptionPlaceholderScreen extends StatelessWidget {
  const SubscriptionPlaceholderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const Positioned.fill(
            child: RepaintBoundary(child: CustomPaint(painter: ShopSky())),
          ),
          SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1140),
                child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 40),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Row(
                          children: [
                            IconButton(
                              onPressed: () => Navigator.of(context).maybePop(),
                              tooltip: 'Back',
                              icon: const Icon(Icons.arrow_back_rounded),
                            ),
                            const Expanded(
                              child: Text('Norie Membership',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      fontSize: 28,
                                      fontWeight: FontWeight.w900)),
                            ),
                            const SizedBox(width: 48),
                          ],
                        ),
                        const SizedBox(height: 16),
                        const Text('Billing unavailable',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                color: Color(0xffffd56a),
                                fontWeight: FontWeight.w900)),
                        const SizedBox(height: 8),
                        const Text(
                            'Compare monthly plans in Philippine pesos (PHP). Paid plans are previews only.',
                            textAlign: TextAlign.center),
                        const SizedBox(height: 24),
                        ShopShelf(minimumWidth: 164, maxColumns: 4, items: [
                          for (final plan in NorieMembershipCatalog.plans)
                            _MembershipPlanCard(plan: plan),
                        ]),
                        const SizedBox(height: 20),
                        const Text(
                            'Offline lessons, quizzes, XP, progression, achievements and mastery stay free. Paying gives no academic advantage.',
                            textAlign: TextAlign.center),
                        const SizedBox(height: 8),
                        const Text(
                            'Norie Credits cannot pay for subscriptions. Proposed AI allowances and managed profiles are not active.',
                            textAlign: TextAlign.center),
                        const SizedBox(height: 16),
                        const SizedBox(height: 8),
                        const Text('Membership help',
                            style: TextStyle(
                                fontSize: 21, fontWeight: FontWeight.w900)),
                        const SizedBox(height: 8),
                        Wrap(spacing: 10, children: [
                          for (final help in _MembershipHelp.values)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 8),
                              child: OutlinedButton.icon(
                                onPressed: () => showDialog<void>(
                                  context: context,
                                  builder: (context) => AlertDialog(
                                    title: Text(help.title),
                                    content: SingleChildScrollView(
                                        child: Text(help.message)),
                                    actions: [
                                      TextButton(
                                        onPressed: () =>
                                            Navigator.of(context).pop(),
                                        child: const Text('Close'),
                                      )
                                    ],
                                  ),
                                ),
                                icon: const Icon(Icons.help_outline_rounded),
                                label: Padding(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 8),
                                  child: Text(help.title),
                                ),
                              ),
                            ),
                        ]),
                      ],
                    )),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MembershipPlanCard extends StatelessWidget {
  const _MembershipPlanCard({required this.plan});

  final NorieMembershipPlan plan;

  @override
  Widget build(BuildContext context) {
    final isFree = plan.id == MembershipPlanId.free;
    final icon = switch (plan.id) {
      MembershipPlanId.free => Icons.menu_book_rounded,
      MembershipPlanId.plus => Icons.auto_awesome_rounded,
      MembershipPlanId.pro => Icons.workspace_premium_rounded,
      MembershipPlanId.family => Icons.family_restroom_rounded
    };
    final accent = switch (plan.id) {
      MembershipPlanId.free => NorieColors.cyan,
      MembershipPlanId.plus => NorieColors.violet,
      MembershipPlanId.pro => NorieColors.orange,
      MembershipPlanId.family => NorieColors.magenta
    };
    return Container(
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: isFree
                  ? [NorieColors.cyan, NorieColors.violet, NorieColors.magenta]
                  : [accent.withValues(alpha: .6), Colors.white24])),
      padding: EdgeInsets.all(isFree ? 2 : 1),
      child: Container(
          padding: EdgeInsets.all(isFree ? 12 : 13),
          decoration: BoxDecoration(
              color: isFree ? const Color(0xff1a2851) : const Color(0xff111832),
              borderRadius: BorderRadius.circular(7)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                  spacing: 6,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Icon(icon, color: accent, size: 20),
                    Text(isFree ? 'AVAILABLE' : 'PROPOSED',
                        style: TextStyle(
                            color: accent,
                            fontWeight: FontWeight.w900,
                            fontSize: 12))
                  ]),
              const SizedBox(height: 14),
              Text(plan.title,
                  style: const TextStyle(
                      fontSize: 19, fontWeight: FontWeight.w900)),
              const SizedBox(height: 8),
              Text.rich(
                  TextSpan(children: [
                    const TextSpan(text: 'PHP '),
                    TextSpan(
                        text: '${plan.monthlyPhp}',
                        style: const TextStyle(
                            fontSize: 32, fontWeight: FontWeight.w900)),
                    const TextSpan(text: ' / mo')
                  ]),
                  style: const TextStyle(fontSize: 13)),
              const Divider(height: 28, color: Colors.white24),
              const SizedBox(height: 12),
              for (final benefit in plan.benefits)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                            isFree
                                ? Icons.check_circle_rounded
                                : Icons.check_rounded,
                            color: accent,
                            size: 17),
                        const SizedBox(width: 5),
                        Expanded(
                            child:
                                Text(benefit.replaceFirst('Proposed: ', ''))),
                      ]),
                ),
              const Spacer(),
              const SizedBox(height: 16),
              SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    key: ValueKey('plan-${plan.id.name}'),
                    style: FilledButton.styleFrom(
                        minimumSize: const Size(0, 52),
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                        backgroundColor:
                            isFree ? accent : const Color(0xff28355b),
                        foregroundColor:
                            isFree ? NorieColors.background : Colors.white),
                    icon: Icon(isFree
                        ? Icons.check_circle_rounded
                        : Icons.visibility_rounded),
                    label: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Text(isFree ? 'Explore Free' : 'Review')),
                    onPressed: () => showDialog<void>(
                        context: context,
                        builder: (context) => AlertDialog(
                              title: Text(isFree
                                  ? 'Your free learning plan'
                                  : 'Review ${plan.title}'),
                              content: SingleChildScrollView(
                                  child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                    Center(
                                        child: NorieCommerceArt(
                                            icon: icon, color: accent)),
                                    Text(
                                        isFree
                                            ? 'PHP 0 / month'
                                            : 'Proposed: PHP ${plan.monthlyPhp} / month',
                                        style: const TextStyle(
                                            fontSize: 22,
                                            fontWeight: FontWeight.w900)),
                                    const SizedBox(height: 12),
                                    for (final benefit in plan.benefits)
                                      Padding(
                                          padding:
                                              const EdgeInsets.only(bottom: 10),
                                          child: Text(benefit)),
                                    Text(
                                        isFree
                                            ? 'Ready to learn offline'
                                            : 'Checkout not connected',
                                        style: const TextStyle(
                                            fontWeight: FontWeight.w900)),
                                    const SizedBox(height: 8),
                                    Text(isFree
                                        ? 'Your core lessons, quizzes and progress are available without a subscription.'
                                        : 'Paid plans are previews while secure billing is being set up. Norie Credits cannot pay for a peso subscription.'),
                                    const SizedBox(height: 10),
                                    const Text(
                                        'No charge. No subscription has started.'),
                                  ])),
                              actions: [
                                FilledButton.icon(
                                    onPressed: () => Navigator.pop(context),
                                    icon: const Icon(Icons.arrow_back_rounded),
                                    label: const Text('Keep exploring'))
                              ],
                            )),
                  )),
            ],
          )),
    );
  }
}

enum _MembershipHelp {
  renewal(
    'Monthly renewal',
    'No subscription starts and no renewal charge occurs in this build. '
        'The proposed paid plans use a monthly billing period. Before launch, '
        'the purchase screen must disclose the final price, renewal terms and '
        'how to cancel. No renewal terms have been activated here.',
  ),
  cancellation(
    'Cancellation help',
    'There is no active subscription to cancel in this build. If you have a '
        'purchase from another service or store, check its subscription management '
        'and support options. Cancellation timing and access after cancellation '
        'depend on the eventual provider and published terms. This help does not '
        'send a cancellation request.',
  ),
  refund(
    'Refund help',
    'This build cannot charge you or issue a refund. For an existing charge, '
        'check the receipt and contact the store or provider that processed it. '
        'Refund eligibility will depend on that provider and applicable terms; '
        'no refund outcome is promised here.',
  ),
  restore(
    'Restore help',
    'No purchase was restored. Restoration is unavailable until a store '
        'integration and authenticated server receipt verification are configured. '
        'When supported, restoration must verify the purchase and the signed-in '
        'account. A local backup or saved plan label cannot activate membership. '
        'Core offline learning remains available.',
  );

  const _MembershipHelp(this.title, this.message);
  final String title;
  final String message;
}

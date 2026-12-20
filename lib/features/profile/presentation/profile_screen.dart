import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/account/norie_account_service.dart';
import '../../../core/release/norie_app_info.dart';
import '../../../core/mascot/tutorial/norie_tutorial_models.dart';
import '../../../core/mascot/tutorial/norie_tutorial_overlay.dart';
import '../../../core/cloud/norie_cloud_sync.dart';
import '../../../core/progression/norie_progression.dart';
import '../../../core/progression/norie_adventure_progress.dart';
import '../data/norie_profile_appearance_store.dart';
import 'norie_appearance_studio.dart';
import '../../../core/theme/norie_theme.dart';
import '../../../core/widgets/norie_fun.dart';
import '../data/norie_profile_photo_store.dart';
import '../../../core/widgets/science_scene.dart';
import '../../commerce/presentation/norie_shop_placeholder_screen.dart';
import '../../commerce/presentation/subscription_placeholder_screen.dart';
import '../../account/presentation/account_screen.dart';
import '../../navigation/presentation/norie_drawer.dart';
import '../../progress/presentation/progress_screen.dart';
import '../../settings/presentation/norie_settings_screen.dart';
import '../../../core/product/norie_product_focus.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({
    super.key,
    this.embedded = false,
    this.onTabSelected,
  });

  final bool embedded;
  final ValueChanged<int>? onTabSelected;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: NorieDrawer(
        selectedSection: NorieDrawerSection.profile,
        onTabSelected: onTabSelected,
      ),
      drawerEdgeDragWidth: 48,
      appBar: embedded
          ? null
          : AppBar(
              title: const Text('Profile'),
              actions: const [
                NorieTutorialReplayButton(
                    definition: NorieTutorialCatalog.profile)
              ],
              backgroundColor: Colors.transparent,
            ),
      body: Stack(
        children: [
          const Positioned.fill(
            child: ScienceScene(
                sky: ScienceSky.chemistry,
                subtle: true,
                child: SizedBox.expand()),
          ),
          SafeArea(
            child: AnimatedBuilder(
              animation: Listenable.merge([
                NorieAccountService.instance,
                NorieProfileAppearanceStore.instance,
                NorieAdventureProgress.instance,
                NorieProfilePhotoStore.instance,
              ]),
              builder: (context, _) {
                return AnimatedBuilder(
                  animation: NorieProgression.instance,
                  builder: (context, _) {
                    final progression = NorieProgression.instance;
                    final account = NorieAccountService.instance;
                    final snapshot = progression.snapshot;

                    return Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 760),
                        child: ListView(
                          padding: const EdgeInsets.fromLTRB(20, 16, 20, 110),
                          children: [
                            if (embedded)
                              Builder(
                                builder: (drawerContext) => ScienceBanner(
                                    accent: NorieColors.cyan,
                                    child: Row(
                                      children: [
                                        IconButton(
                                          onPressed: () =>
                                              Scaffold.of(drawerContext)
                                                  .openDrawer(),
                                          tooltip: 'Open menu',
                                          style: IconButton.styleFrom(
                                            backgroundColor:
                                                NorieColors.surface,
                                            side: const BorderSide(
                                                color: NorieColors.border),
                                          ),
                                          icon: const Icon(Icons.menu_rounded),
                                        ),
                                        const SizedBox(width: 10),
                                        const Expanded(
                                            child: Text(
                                          'Profile',
                                          style: TextStyle(
                                            fontSize: 21,
                                            fontWeight: FontWeight.w900,
                                          ),
                                        )),
                                        const NorieTutorialReplayButton(
                                            definition:
                                                NorieTutorialCatalog.profile),
                                      ],
                                    )),
                              ),
                            if (embedded) const SizedBox(height: 22),
                            if (NorieProductFocus.showsShop ||
                                NorieProductFocus.showsMembership)
                              _CommercePreviewRow(
                                onMembershipTap: () {
                                  Navigator.of(context).push(
                                    MaterialPageRoute<void>(
                                      builder: (_) =>
                                          const SubscriptionPlaceholderScreen(),
                                    ),
                                  );
                                },
                                onShopTap: () {
                                  Navigator.of(context).push(
                                    MaterialPageRoute<void>(
                                      builder: (_) =>
                                          const NorieShopPlaceholderScreen(),
                                    ),
                                  );
                                },
                              ),
                            if (NorieProductFocus.showsShop ||
                                NorieProductFocus.showsMembership)
                              const SizedBox(height: 14),
                            NorieAppearancePreview(
                              shopFrameId: progression.equippedFrameId,
                              shopBadgeId: progression.equippedBadgeId,
                              shopThemeId: progression.equippedThemeId,
                              rankLevel: snapshot.level,
                              value: NorieProfileAppearanceStore.instance.value,
                              displayName:
                                  account.displayName?.isNotEmpty == true
                                      ? account.displayName!
                                      : 'Norie Learner',
                              subtitle:
                                  'Level ${snapshot.level} / ${snapshot.title}',
                              trophyLabels: NorieProfileAppearanceStore
                                  .instance.value.showcase
                                  .where(NorieAdventureProgress
                                      .instance.trophyIds.contains)
                                  .map(trophyLabel)
                                  .toList(),
                            ),
                            const SizedBox(height: 12),
                            NorieLedge(
                              color: NorieColors.violet,
                              child: FilledButton.icon(
                                onPressed: () => Navigator.of(context).push(
                                    MaterialPageRoute<void>(
                                        builder: (_) => NorieAppearanceStudio(
                                            displayName: account.displayName
                                                        ?.isNotEmpty ==
                                                    true
                                                ? account.displayName!
                                                : 'Norie Learner'))),
                                icon: const Icon(Icons.palette_rounded),
                                label: const Text(
                                    'Profile studio · picture & collection'),
                                style: FilledButton.styleFrom(
                                  backgroundColor: NorieColors.violet,
                                  foregroundColor: NorieColors.background,
                                  minimumSize: const Size.fromHeight(48),
                                  textStyle: const TextStyle(
                                      fontWeight: FontWeight.w900),
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(16)),
                                ),
                              ),
                            ),
                            const SizedBox(height: 18),
                            _AccountSummaryCard(account: account),
                            const SizedBox(height: 12),
                            _ProfileLink(
                              icon: Icons.insights_rounded,
                              color: NorieColors.cyan,
                              title: 'Your progress',
                              subtitle:
                                  'Level ${snapshot.level} · ${snapshot.totalXp} XP · ${progression.currentStreak}-day streak',
                              onTap: () => onTabSelected != null
                                  ? onTabSelected!(3)
                                  : Navigator.of(context).push(
                                      MaterialPageRoute<void>(
                                          builder: (_) =>
                                              const ProgressScreen())),
                            ),
                            const SizedBox(height: 10),
                            _ProfileLink(
                              icon: Icons.settings_rounded,
                              color: NorieColors.violet,
                              title: 'Settings',
                              subtitle:
                                  'Sound, accessibility, progress backup and about',
                              onTap: () => Navigator.of(context).push(
                                  MaterialPageRoute<void>(
                                      builder: (_) =>
                                          const NorieSettingsScreen())),
                            ),
                            const SizedBox(height: 10),
                            _ProfileLink(
                              icon: Icons.privacy_tip_outlined,
                              color: NorieColors.cyan,
                              title: 'Learning data',
                              subtitle: 'What stays here and what can sync',
                              onTap: () => _showLearningData(
                                  context, account.isCloudConfigured),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

Future<void> _openNotice(BuildContext context, Uri uri) async {
  try {
    if (await launchUrl(uri, mode: LaunchMode.externalApplication)) return;
  } catch (_) {}
  if (!context.mounted) return;
  await showDialog<void>(
    context: context,
    builder: (context) => AlertDialog(
      scrollable: true,
      title: const Text('Could not open the page'),
      content: SelectableText(uri.toString()),
      actions: [
        TextButton(
            onPressed: () => Navigator.pop(context), child: const Text('OK')),
      ],
    ),
  );
}

Future<void> _showLearningData(BuildContext context, bool cloudEnabled) =>
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        scrollable: true,
        title: const Text('Learning data'),
        content: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
                'Norie saves lesson progress and practice history on this device so you can study offline. Clearing app data can erase unsynced work.'),
            const SizedBox(height: 12),
            Text(cloudEnabled
                ? 'When you sign in, Norie can sync XP, lesson counts, answer statistics, streaks and topic mastery with your account. Signing out does not delete your account or its cloud data.'
                : 'Account sync is unavailable in this build. You can back up progress in Settings.'),
            const SizedBox(height: 12),
            const Text(
                'Guest XP can reset on updates. Keep backup files private, especially on shared devices.'),
            const SizedBox(height: 12),
            const Text('Android permissions',
                style: TextStyle(fontWeight: FontWeight.bold)),
            const Text(
                'You can study without notifications. If you turn on reminders, Android can show them on your lock screen and restore them after a restart.'),
            const SizedBox(height: 12),
            const Text(
                'Android lists camera access for classroom QR scanning where available. You do not need the camera for offline lessons. Share assignments and results only on trusted Wi-Fi: local classroom transfers are not encrypted.'),
            const SizedBox(height: 12),
            const Text('Study materials',
                style: TextStyle(fontWeight: FontWeight.bold)),
            const Text(
                'Cloud study tools use the internet. Uploaded files and notes can be stored online and sent to AI providers. The local study generator saves notes and decks unencrypted on this computer.'),
            const SizedBox(height: 12),
            const Text(
                'Leave out names, contact details and private school records. Ask a trusted adult before sharing material if you are unsure.'),
            if (NorieAppInfo.privacyPolicy case final policy?)
              TextButton.icon(
                onPressed: () => _openNotice(context, policy),
                icon: const Icon(Icons.open_in_new),
                label: const Text('Privacy policy'),
              ),
            if (NorieAppInfo.deletionRequest case final deletion?)
              TextButton.icon(
                onPressed: () => _openNotice(context, deletion),
                icon: const Icon(Icons.open_in_new),
                label: const Text('Request account deletion'),
              ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );

class _CommercePreviewRow extends StatelessWidget {
  const _CommercePreviewRow({
    required this.onMembershipTap,
    required this.onShopTap,
  });

  final VoidCallback onMembershipTap;
  final VoidCallback onShopTap;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final compact = constraints.maxWidth < 520;
        final membership = _CommerceTile(
          icon: Icons.workspace_premium_rounded,
          title: 'Membership',
          subtitle: 'Free · Plus · Pro preview',
          accent: NorieColors.violet,
          onTap: onMembershipTap,
        );
        final shop = _CommerceTile(
          icon: Icons.storefront_rounded,
          title: 'Norie Shop',
          subtitle: 'Credits · boosts · themes',
          accent: NorieColors.orange,
          onTap: onShopTap,
        );

        if (compact) {
          return Column(
            children: [
              membership,
              const SizedBox(height: 10),
              shop,
            ],
          );
        }

        return Row(
          children: [
            Expanded(child: membership),
            const SizedBox(width: 10),
            Expanded(child: shop),
          ],
        );
      },
    );
  }
}

class _CommerceTile extends StatelessWidget {
  const _CommerceTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.accent,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Color accent;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Ink(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                accent.withValues(alpha: .13),
                NorieColors.surface.withValues(alpha: .92),
              ],
            ),
            border: Border.all(color: accent.withValues(alpha: .27)),
          ),
          child: Row(
            children: [
              Container(
                width: 45,
                height: 45,
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: .12),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(icon, color: accent),
              ),
              const SizedBox(width: 11),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        color: NorieColors.textSecondary,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.chevron_right_rounded,
                color: accent,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AccountSummaryCard extends StatelessWidget {
  const _AccountSummaryCard({required this.account});

  final NorieAccountService account;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: NorieCloudSync.instance,
      builder: (context, _) {
        final sync = NorieCloudSync.instance;
        final signedIn = account.isSignedIn;
        final status = signedIn
            ? switch (sync.status) {
                NorieCloudSyncStatus.syncing => 'Synchronizing…',
                NorieCloudSyncStatus.pending => 'Waiting to synchronize',
                NorieCloudSyncStatus.synced => 'Cloud synchronized',
                NorieCloudSyncStatus.error => 'Sync needs attention',
                _ => 'Cloud account connected',
              }
            : account.isCloudConfigured
                ? 'Guest XP resets on updates. Sign in and transfer progress to keep your XP.'
                : 'Local-only build. Guest XP resets on updates.';

        final statusColor = signedIn
            ? switch (sync.status) {
                NorieCloudSyncStatus.synced => NorieColors.green,
                NorieCloudSyncStatus.error => NorieColors.magenta,
                NorieCloudSyncStatus.syncing => NorieColors.orange,
                NorieCloudSyncStatus.pending => NorieColors.orange,
                _ => NorieColors.cyan,
              }
            : NorieColors.textSecondary;

        return Material(
          color: NorieColors.surface,
          borderRadius: BorderRadius.circular(19),
          child: InkWell(
            borderRadius: BorderRadius.circular(19),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const AccountScreen(),
                ),
              );
            },
            child: Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(19),
                border: Border.all(color: NorieColors.border),
              ),
              child: Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: statusColor.withValues(alpha: .10),
                      borderRadius: BorderRadius.circular(13),
                    ),
                    child: Icon(
                      signedIn
                          ? Icons.cloud_done_rounded
                          : Icons.cloud_outlined,
                      color: statusColor,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          signedIn
                              ? account.email ?? 'Norie Account'
                              : 'Norie Account',
                          style: const TextStyle(
                            fontWeight: FontWeight.w900,
                            fontSize: 13,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          status,
                          style: TextStyle(
                            color: statusColor,
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(
                    Icons.chevron_right_rounded,
                    color: NorieColors.textSecondary,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _ProfileLink extends StatelessWidget {
  const _ProfileLink({
    required this.icon,
    required this.color,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final Color color;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => NorieChunkyCard(
        accent: color,
        onTap: onTap,
        semanticLabel: title,
        radius: 20,
        padding: const EdgeInsets.all(15),
        child: Row(children: [
          NorieSticker(icon: icon, color: color, size: 42, wiggles: 0),
          const SizedBox(width: 12),
          Expanded(
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title,
                  style: const TextStyle(
                      fontSize: 15, fontWeight: FontWeight.w900)),
              const SizedBox(height: 2),
              Text(subtitle,
                  style: const TextStyle(
                      color: NorieColors.textSecondary,
                      fontSize: 12,
                      height: 1.3)),
            ]),
          ),
          Icon(Icons.chevron_right_rounded, color: color),
        ]),
      );
}

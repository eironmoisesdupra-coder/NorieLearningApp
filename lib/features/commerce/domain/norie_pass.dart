import 'package:flutter/foundation.dart';

import 'norie_membership.dart';

/// Norie Pass: the paid tier that unlocks longer anatomy quizzes.
///
/// Access follows the authenticated membership authority. Billing is not
/// connected in this release, so [active] is false for everyone and locked
/// features say "coming soon". Never grant access from client-side state.
class NoriePass {
  NoriePass._();

  static MembershipAvailability _availability =
      const MembershipAvailability.unavailable();

  static bool? _testOverride;

  static bool get active => _testOverride ?? _availability.paidAccessEnabled;

  /// Whether checkout exists yet; locked prompts use this to avoid offering
  /// a purchase that cannot happen.
  static bool get purchasable => _availability.billingAvailable;

  static void update(MembershipAvailability availability) =>
      _availability = availability;

  @visibleForTesting
  static set activeForTesting(bool? value) => _testOverride = value;
}

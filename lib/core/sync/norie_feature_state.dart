import 'dart:convert';
import 'package:flutter/foundation.dart';

import 'package:uuid/uuid.dart';

import 'norie_sync_event_journal.dart';

/// Portable extensions to the legacy progress read model. Cloud RPCs store
/// these separately; older app binaries never receive unsupported state keys.
abstract final class NorieFeatureState {
  /// Keys written by app versions that still had Classroom and Seasonal
  /// Learning. They are accepted in old backups and then ignored.
  static const retiredKeys = {'classroom_state', 'seasonal_state'};

  /// Mirrors the progression fixture boundary; never used during app recovery.
  @visibleForTesting
  static void resetAsyncQueuesForTesting() {
    // ignore: invalid_use_of_visible_for_testing_member
    NorieSyncEventJournal.instance.resetAsyncQueuesForTesting();
  }

  static Object? _captureFailure;
  static final List<Object> _loadFailures = [];

  static Map<String, dynamic> exportState() => {
        'sync_event_journal': NorieSyncEventJournal.instance.exportState(),
      };

  static void validate(Map<String, dynamic> state) {
    if (state.containsKey('sync_event_journal')) {
      NorieSyncEventJournal.validateState(state['sync_event_journal']);
      if (utf8.encode(jsonEncode(state['sync_event_journal'])).length >
          4 * 1024 * 1024) {
        throw const FormatException('Saved event data is too large.');
      }
    }
  }

  static Future<void> load({bool force = false}) async {
    _loadFailures.clear();
    // Damaged optional feature files must not prevent core offline lessons
    // opening. Retain the failure so sync/backup cannot silently overwrite them.
    try {
      await NorieSyncEventJournal.instance.load(force: force);
    } catch (error) {
      _loadFailures.add(error);
    }
    _captureFailure = null;
  }

  static void applyValidatedState(Map<String, dynamic> state) {
    validate(state);
    // Legacy imports have no event history: preserve their existing numeric
    // totals without inventing receipts or replaying their embedded rewards.
    NorieSyncEventJournal.instance.applyValidatedState(
        state['sync_event_journal'] ?? NorieSyncEventJournal.emptyState);
    _captureFailure = null;
    _loadFailures.clear();
  }

  static Map<String, dynamic> merge(
          Map<String, dynamic> a, Map<String, dynamic> b) =>
      {
        'sync_event_journal': NorieSyncEventJournal.merge(
            a['sync_event_journal'], b['sync_event_journal']),
      };

  /// A bounded migration receipt, never a command that awards currency.
  /// Failure cannot cancel already performed local learning; explicit saves
  /// and cloud sync report it instead of silently dropping an accepted receipt.
  static void recordFact(String type, String entity,
      {Map<String, dynamic> data = const {}}) {
    if (entity.isEmpty) return;
    try {
      NorieSyncEventJournal.instance.record(
          type: type,
          entityId: entity,
          data: data,
          eventId: const Uuid()
              .v5(Namespace.url.value, jsonEncode(['norie', type, entity])));
    } catch (error) {
      _captureFailure = error;
    }
  }

  static Future<void> flush({bool retry = false}) async {
    // An unloaded store may hold an empty in-memory placeholder. Never let a
    // retry persist that placeholder over the damaged file needing recovery.
    if (_loadFailures.isNotEmpty) {
      throw StateError(
          'Some saved feature data needs recovery: ${_loadFailures.first}');
    }
    await NorieSyncEventJournal.instance.flush(retry: retry);
    if (_captureFailure != null) {
      throw StateError('Operation receipts need attention: $_captureFailure');
    }
  }
}

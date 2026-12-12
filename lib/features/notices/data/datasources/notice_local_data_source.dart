import 'package:shared_preferences/shared_preferences.dart';

/// Saves the IDs of read notices on the device, so read state survives
/// an app restart.
class NoticeLocalDataSource {
  NoticeLocalDataSource(this._prefs);

  static const _key = 'read_notice_ids';

  final SharedPreferencesAsync _prefs;

  /// Writes run one after another, so two quick saves can't overwrite
  /// each other (read -> change -> write is not atomic).
  Future<void> _queue = Future.value();

  Future<Set<String>> readIds() async {
    final ids = await _prefs.getStringList(_key);
    return ids?.toSet() ?? <String>{};
  }

  Future<void> addReadIds(Iterable<String> ids) {
    final toAdd = ids.toSet();
    final next = _queue.then((_) async {
      final current = await readIds();
      await _prefs.setStringList(_key, {...current, ...toAdd}.toList());
    });
    // Keep the queue alive even if one write fails.
    _queue = next.catchError((Object _) {});
    return next;
  }
}

import 'package:shared_preferences/shared_preferences.dart';

/// Saves the read state the user set on this device, so it survives an
/// app restart. It has to store "unread" too: the mock server starts every
/// launch from the seed file, where some notices are read.
class NoticeLocalDataSource {
  NoticeLocalDataSource(this._prefs);

  static const _key = 'notice_read_overrides';

  final SharedPreferencesAsync _prefs;

  /// Writes run one after another, so two quick saves can't overwrite
  /// each other (read -> change -> write is not atomic).
  Future<void> _queue = Future.value();

  /// One entry per notice the user changed on this device: `id:1` = read,
  /// `id:0` = unread. It overrides whatever the server said.
  Future<Map<String, bool>> overrides() async {
    final entries = await _prefs.getStringList(_key) ?? const [];
    return {
      for (final entry in entries)
        if (entry.lastIndexOf(':') case final i when i > 0)
          entry.substring(0, i): entry.substring(i + 1) == '1',
    };
  }

  Future<void> setRead(Iterable<String> ids, {required bool isRead}) {
    final changed = {for (final id in ids) id: isRead};
    final next = _queue.then((_) async {
      final current = await overrides();
      current.addAll(changed);
      await _prefs.setStringList(_key, [
        for (final entry in current.entries)
          '${entry.key}:${entry.value ? 1 : 0}',
      ]);
    });
    // Keep the queue alive even if one write fails.
    _queue = next.catchError((Object _) {});
    return next;
  }
}

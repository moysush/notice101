import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'debug_flags.g.dart';

/// Switches that make the mock API misbehave on purpose, so the error,
/// empty and rollback states can be shown on demand.
///
/// There are no random errors: each "fail" switch works once, then turns
/// itself off.
class DebugFlags extends ChangeNotifier {
  bool _failNextLoad = false;
  bool _failNextSave = false;
  bool _forceEmpty = false;

  bool get failNextLoad => _failNextLoad;
  set failNextLoad(bool value) {
    _failNextLoad = value;
    notifyListeners();
  }

  bool get failNextSave => _failNextSave;
  set failNextSave(bool value) {
    _failNextSave = value;
    notifyListeners();
  }

  /// Stays on until switched off. Makes GET /notices return an empty list.
  bool get forceEmpty => _forceEmpty;
  set forceEmpty(bool value) {
    _forceEmpty = value;
    notifyListeners();
  }

  /// True once if the next load should fail; then the switch turns off.
  bool consumeFailNextLoad() {
    if (!_failNextLoad) return false;
    failNextLoad = false;
    return true;
  }

  /// True once if the next save should fail; then the switch turns off.
  bool consumeFailNextSave() {
    if (!_failNextSave) return false;
    failNextSave = false;
    return true;
  }
}

@Riverpod(keepAlive: true)
DebugFlags debugFlags(Ref ref) {
  final flags = DebugFlags();
  ref.onDispose(flags.dispose);
  return flags;
}

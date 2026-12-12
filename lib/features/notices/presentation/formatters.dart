import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show DateFormat, NumberFormat;

/// Same shape as easy_localization's `context.tr`, so callers can pass it in.
typedef Translate = String Function(String key, {Map<String, String>? namedArgs});

/// "Just now", "5 min ago", "2 h ago", "Yesterday", "Mon", "Dec 4".
///
/// [now] is the server time, so the labels do not depend on the phone clock.
String formatNoticeTime({
  required DateTime published,
  required DateTime now,
  required String locale,
  required Translate tr,
}) {
  final diff = now.difference(published);
  if (diff.inMinutes < 1) return tr('time.justNow');
  if (diff.inHours < 1) {
    return tr(
      'time.minutesAgo',
      namedArgs: {'n': formatCount(diff.inMinutes, locale)},
    );
  }

  final days = DateUtils.dateOnly(now)
      .difference(DateUtils.dateOnly(published))
      .inDays;
  if (days == 0) {
    return tr(
      'time.hoursAgo',
      namedArgs: {'n': formatCount(diff.inHours, locale)},
    );
  }
  if (days == 1) return tr('time.yesterday');
  if (days < 7) return DateFormat.E(locale).format(published);
  return DateFormat.MMMd(locale).format(published);
}

/// Numbers in the user's language: 3 in English, ৩ in Bangla.
String formatCount(int value, String locale) {
  return NumberFormat.decimalPattern(locale).format(value);
}

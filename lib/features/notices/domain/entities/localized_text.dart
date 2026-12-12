import 'package:freezed_annotation/freezed_annotation.dart';

part 'localized_text.freezed.dart';

/// A text that exists in English and Bangla.
@freezed
abstract class LocalizedText with _$LocalizedText {
  const LocalizedText._();

  const factory LocalizedText({required String en, required String bn}) =
      _LocalizedText;

  /// Picks the text for a language code ('en' or 'bn'). Defaults to English.
  String of(String languageCode) => languageCode == 'bn' ? bn : en;
}

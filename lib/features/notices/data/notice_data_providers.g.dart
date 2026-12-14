// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notice_data_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Dio with the mock server plugged in. To use a real API, remove the
/// adapter line and change baseUrl. Nothing else in the app changes.

@ProviderFor(noticeDio)
final noticeDioProvider = NoticeDioProvider._();

/// Dio with the mock server plugged in. To use a real API, remove the
/// adapter line and change baseUrl. Nothing else in the app changes.

final class NoticeDioProvider extends $FunctionalProvider<Dio, Dio, Dio>
    with $Provider<Dio> {
  /// Dio with the mock server plugged in. To use a real API, remove the
  /// adapter line and change baseUrl. Nothing else in the app changes.
  NoticeDioProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticeDioProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeDioHash();

  @$internal
  @override
  $ProviderElement<Dio> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Dio create(Ref ref) {
    return noticeDio(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Dio value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Dio>(value),
    );
  }
}

String _$noticeDioHash() => r'd23d8f2c268791c0249b7f604ad5684ae64dfbcd';

/// The real repository. `main.dart` plugs it into the presentation layer's
/// `noticeRepositoryProvider`.

@ProviderFor(noticeRepositoryImpl)
final noticeRepositoryImplProvider = NoticeRepositoryImplProvider._();

/// The real repository. `main.dart` plugs it into the presentation layer's
/// `noticeRepositoryProvider`.

final class NoticeRepositoryImplProvider
    extends
        $FunctionalProvider<
          NoticeRepository,
          NoticeRepository,
          NoticeRepository
        >
    with $Provider<NoticeRepository> {
  /// The real repository. `main.dart` plugs it into the presentation layer's
  /// `noticeRepositoryProvider`.
  NoticeRepositoryImplProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticeRepositoryImplProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeRepositoryImplHash();

  @$internal
  @override
  $ProviderElement<NoticeRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  NoticeRepository create(Ref ref) {
    return noticeRepositoryImpl(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticeRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticeRepository>(value),
    );
  }
}

String _$noticeRepositoryImplHash() =>
    r'f09ed26f600631ece86bccf07a3b4ac3890baaab';

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notice_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The repository the presentation layer works with. It is only an
/// interface here; `main.dart` (the composition root) overrides it with the
/// data layer's implementation, and tests override it with a fake.

@ProviderFor(noticeRepository)
final noticeRepositoryProvider = NoticeRepositoryProvider._();

/// The repository the presentation layer works with. It is only an
/// interface here; `main.dart` (the composition root) overrides it with the
/// data layer's implementation, and tests override it with a fake.

final class NoticeRepositoryProvider
    extends
        $FunctionalProvider<
          NoticeRepository,
          NoticeRepository,
          NoticeRepository
        >
    with $Provider<NoticeRepository> {
  /// The repository the presentation layer works with. It is only an
  /// interface here; `main.dart` (the composition root) overrides it with the
  /// data layer's implementation, and tests override it with a fake.
  NoticeRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticeRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeRepositoryHash();

  @$internal
  @override
  $ProviderElement<NoticeRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  NoticeRepository create(Ref ref) {
    return noticeRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticeRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticeRepository>(value),
    );
  }
}

String _$noticeRepositoryHash() => r'cad068eab91dc348ac0134a81de153a520451ea0';

@ProviderFor(getNotices)
final getNoticesProvider = GetNoticesProvider._();

final class GetNoticesProvider
    extends $FunctionalProvider<GetNotices, GetNotices, GetNotices>
    with $Provider<GetNotices> {
  GetNoticesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getNoticesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getNoticesHash();

  @$internal
  @override
  $ProviderElement<GetNotices> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  GetNotices create(Ref ref) {
    return getNotices(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetNotices value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetNotices>(value),
    );
  }
}

String _$getNoticesHash() => r'ceeaa04e241bccfab5bd80939beb8869a53f57a4';

@ProviderFor(markNoticeRead)
final markNoticeReadProvider = MarkNoticeReadProvider._();

final class MarkNoticeReadProvider
    extends $FunctionalProvider<MarkNoticeRead, MarkNoticeRead, MarkNoticeRead>
    with $Provider<MarkNoticeRead> {
  MarkNoticeReadProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'markNoticeReadProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$markNoticeReadHash();

  @$internal
  @override
  $ProviderElement<MarkNoticeRead> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  MarkNoticeRead create(Ref ref) {
    return markNoticeRead(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MarkNoticeRead value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MarkNoticeRead>(value),
    );
  }
}

String _$markNoticeReadHash() => r'817b75f008d092eea4519cf7e8dddcecde8837e3';

@ProviderFor(markNoticeUnread)
final markNoticeUnreadProvider = MarkNoticeUnreadProvider._();

final class MarkNoticeUnreadProvider
    extends
        $FunctionalProvider<
          MarkNoticeUnread,
          MarkNoticeUnread,
          MarkNoticeUnread
        >
    with $Provider<MarkNoticeUnread> {
  MarkNoticeUnreadProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'markNoticeUnreadProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$markNoticeUnreadHash();

  @$internal
  @override
  $ProviderElement<MarkNoticeUnread> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  MarkNoticeUnread create(Ref ref) {
    return markNoticeUnread(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MarkNoticeUnread value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MarkNoticeUnread>(value),
    );
  }
}

String _$markNoticeUnreadHash() => r'c9795d3db48b7807fe3a236205b59756479084f6';

@ProviderFor(markAllNoticesRead)
final markAllNoticesReadProvider = MarkAllNoticesReadProvider._();

final class MarkAllNoticesReadProvider
    extends
        $FunctionalProvider<
          MarkAllNoticesRead,
          MarkAllNoticesRead,
          MarkAllNoticesRead
        >
    with $Provider<MarkAllNoticesRead> {
  MarkAllNoticesReadProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'markAllNoticesReadProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$markAllNoticesReadHash();

  @$internal
  @override
  $ProviderElement<MarkAllNoticesRead> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  MarkAllNoticesRead create(Ref ref) {
    return markAllNoticesRead(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MarkAllNoticesRead value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MarkAllNoticesRead>(value),
    );
  }
}

String _$markAllNoticesReadHash() =>
    r'c586f14bb16eca300d12bbd6ae67be147c8bc4b7';

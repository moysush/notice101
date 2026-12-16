// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notices_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Holds the notice list and handles every change to read state.
///
/// Saves are optimistic: the list changes first, then the use case runs.
/// If the save fails, only the notices this call changed are rolled back.

@ProviderFor(NoticesController)
final noticesControllerProvider = NoticesControllerProvider._();

/// Holds the notice list and handles every change to read state.
///
/// Saves are optimistic: the list changes first, then the use case runs.
/// If the save fails, only the notices this call changed are rolled back.
final class NoticesControllerProvider
    extends $AsyncNotifierProvider<NoticesController, NoticeFeed> {
  /// Holds the notice list and handles every change to read state.
  ///
  /// Saves are optimistic: the list changes first, then the use case runs.
  /// If the save fails, only the notices this call changed are rolled back.
  NoticesControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticesControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticesControllerHash();

  @$internal
  @override
  NoticesController create() => NoticesController();
}

String _$noticesControllerHash() => r'65351dc30af64ba8e4926455e9cfea775da34da4';

/// Holds the notice list and handles every change to read state.
///
/// Saves are optimistic: the list changes first, then the use case runs.
/// If the save fails, only the notices this call changed are rolled back.

abstract class _$NoticesController extends $AsyncNotifier<NoticeFeed> {
  FutureOr<NoticeFeed> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<NoticeFeed>, NoticeFeed>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<NoticeFeed>, NoticeFeed>,
              AsyncValue<NoticeFeed>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

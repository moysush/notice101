// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'debug_flags.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(debugFlags)
final debugFlagsProvider = DebugFlagsProvider._();

final class DebugFlagsProvider
    extends $FunctionalProvider<DebugFlags, DebugFlags, DebugFlags>
    with $Provider<DebugFlags> {
  DebugFlagsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'debugFlagsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$debugFlagsHash();

  @$internal
  @override
  $ProviderElement<DebugFlags> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  DebugFlags create(Ref ref) {
    return debugFlags(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DebugFlags value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DebugFlags>(value),
    );
  }
}

String _$debugFlagsHash() => r'6ad4810162d4e314a9b0552eb952e8211555ad6d';

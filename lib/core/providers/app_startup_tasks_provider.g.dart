// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_startup_tasks_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Additional startup tasks contributed by feature composition roots.
///
/// Defaults to an empty list so `core` never imports feature code. The root
/// `ProviderScope` in `main.dart` overrides this provider with the tasks owned
/// by individual features.

@ProviderFor(appStartupTasks)
final appStartupTasksProvider = AppStartupTasksProvider._();

/// Additional startup tasks contributed by feature composition roots.
///
/// Defaults to an empty list so `core` never imports feature code. The root
/// `ProviderScope` in `main.dart` overrides this provider with the tasks owned
/// by individual features.

final class AppStartupTasksProvider
    extends
        $FunctionalProvider<
          List<AppStartupTask>,
          List<AppStartupTask>,
          List<AppStartupTask>
        >
    with $Provider<List<AppStartupTask>> {
  /// Additional startup tasks contributed by feature composition roots.
  ///
  /// Defaults to an empty list so `core` never imports feature code. The root
  /// `ProviderScope` in `main.dart` overrides this provider with the tasks owned
  /// by individual features.
  AppStartupTasksProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appStartupTasksProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appStartupTasksHash();

  @$internal
  @override
  $ProviderElement<List<AppStartupTask>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  List<AppStartupTask> create(Ref ref) {
    return appStartupTasks(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<AppStartupTask> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<AppStartupTask>>(value),
    );
  }
}

String _$appStartupTasksHash() => r'36bd01e5514ebb269f69bc4a0719618e346d9f03';

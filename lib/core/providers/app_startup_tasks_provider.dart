import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_startup_tasks_provider.g.dart';

/// A task executed during application startup before the first frame.
typedef AppStartupTask = Future<void> Function();

/// Additional startup tasks contributed by feature composition roots.
///
/// Defaults to an empty list so `core` never imports feature code. The root
/// `ProviderScope` in `main.dart` overrides this provider with the tasks owned
/// by individual features.
@Riverpod(keepAlive: true)
List<AppStartupTask> appStartupTasks(Ref ref) => const [];

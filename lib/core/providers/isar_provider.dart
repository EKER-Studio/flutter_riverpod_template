import 'dart:io';

import 'package:isar_community/isar.dart';
import 'package:path_provider/path_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../features/settings/data/models/user_preferences_model.dart';
import '../../features/todos/data/models/todo_model.dart';
import '../utils/app_logger.dart';

part 'isar_provider.g.dart';

const CompactCondition _defaultCompactCondition = CompactCondition(
  minFileSize: 10 * 1024 * 1024,
  minRatio: 1.25,
);

/// Asynchronously initializes and provides the singleton [Isar] database instance.
@Riverpod(keepAlive: true)
Future<Isar> isarDb(Ref ref) async {
  final directory = await getApplicationDocumentsDirectory();
  final schemas = <CollectionSchema<dynamic>>[
    TodoModelSchema,
    UserPreferencesModelSchema,
  ];

  final existing = Isar.getInstance();
  final isar = existing ?? await _openWithRecovery(schemas, directory.path);

  ref.onDispose(() {
    if (isar.isOpen) {
      isar.close();
    }
  });
  return isar;
}

Future<Isar> _openWithRecovery(
  List<CollectionSchema<dynamic>> schemas,
  String directoryPath,
) async {
  try {
    return await Isar.open(
      schemas,
      directory: directoryPath,
      compactOnLaunch: _defaultCompactCondition,
    );
  } on IsarError catch (error, stack) {
    AppLogger.error(
      'Isar.open failed; backing up database files before recovery open',
      error: error,
      stackTrace: stack,
    );
    await _backupCorruptedDatabase(directoryPath);
    return Isar.open(
      schemas,
      directory: directoryPath,
      compactOnLaunch: _defaultCompactCondition,
    );
  }
}

Future<void> _backupCorruptedDatabase(String directoryPath) async {
  final timestamp = DateTime.now().millisecondsSinceEpoch;
  for (final fileName in const ['default.isar', 'default.isar.lock']) {
    final file = File('$directoryPath/$fileName');
    if (await file.exists()) {
      await file.rename('$directoryPath/$fileName.corrupt.$timestamp');
    }
  }
}

/// Provides the synchronous [Isar] database instance for repositories.
///
/// Pre-warmed during application startup by `appStartupProvider`.
@Riverpod(keepAlive: true)
Isar isar(Ref ref) {
  return ref.watch(isarDbProvider).requireValue;
}

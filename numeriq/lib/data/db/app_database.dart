import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter/foundation.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'app_database.g.dart';

/// Offline-first local store (Drift / SQLite).
/// Assumption: native platforms use file SQLite; tests may use in-memory.
class AppProfiles extends Table {
  TextColumn get id => text()();
  TextColumn get displayName => text()();
  TextColumn get band => text()(); // prasekolah | std1 | std2 | std3
  TextColumn get avatarKey => text().withDefault(const Constant('star'))();
  IntColumn get xp => integer().withDefault(const Constant(0))();
  IntColumn get streakDays => integer().withDefault(const Constant(0))();
  DateTimeColumn get lastActiveAt => dateTime().nullable()();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

class NodeProgress extends Table {
  TextColumn get profileId => text()();
  TextColumn get nodeId => text()();
  RealColumn get mastery => real().withDefault(const Constant(0))();
  IntColumn get attempts => integer().withDefault(const Constant(0))();
  IntColumn get correct => integer().withDefault(const Constant(0))();
  TextColumn get recentResultsJson => text().withDefault(const Constant('[]'))();
  IntColumn get secondsSpent => integer().withDefault(const Constant(0))();
  TextColumn get status =>
      text().withDefault(const Constant('available'))(); // locked|available|in_progress|mastered|remedial
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {profileId, nodeId};
}

class SessionLogs extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get profileId => text()();
  TextColumn get nodeId => text()();
  IntColumn get secondsSpent => integer()();
  RealColumn get sessionAccuracy => real()();
  TextColumn get action => text()(); // levelUp|practice|catchUp|challengeMe
  IntColumn get xpEarned => integer().withDefault(const Constant(0))();
  DateTimeColumn get completedAt => dateTime()();
}

class SyncOutbox extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get payloadJson => text()();
  DateTimeColumn get createdAt => dateTime()();
  BoolColumn get synced => boolean().withDefault(const Constant(false))();
}

class AppMeta extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();

  @override
  Set<Column> get primaryKey => {key};
}

@DriftDatabase(tables: [AppProfiles, NodeProgress, SessionLogs, SyncOutbox, AppMeta])
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.e);

  @override
  int get schemaVersion => 1;

  static AppDatabase connect() {
    return AppDatabase(LazyDatabase(() async {
      if (kIsWeb) {
        // Web: in-memory Drift; durable prefs mirrored via SharedPreferences layer.
        return NativeDatabase.memory();
      }
      Directory dir;
      try {
        dir = await getApplicationDocumentsDirectory();
      } catch (_) {
        // Some Linux desktop / CI shells lack XDG document dirs.
        dir = Directory(
          p.join(Directory.systemTemp.path, 'numeriq_offline'),
        );
        await dir.create(recursive: true);
      }
      final file = File(p.join(dir.path, 'numeriq_offline.sqlite'));
      return NativeDatabase.createInBackground(file);
    }));
  }

  static AppDatabase memory() => AppDatabase(NativeDatabase.memory());
}

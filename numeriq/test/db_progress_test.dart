import 'dart:ffi';

import 'package:flutter_test/flutter_test.dart';
import 'package:numeriq/data/db/app_database.dart';
import 'package:sqlite3/open.dart';
import 'package:sqlite3/sqlite3.dart';

void main() {
  setUpAll(() {
    open.overrideFor(OperatingSystem.linux, () {
      return DynamicLibrary.open('libsqlite3.so.0');
    });
    sqlite3.openInMemory().dispose();
  });

  test('profiles and progress persist in Drift memory DB', () async {
    final db = AppDatabase.memory();
    addTearDown(db.close);

    final now = DateTime.now().toUtc();
    await db.into(db.appProfiles).insert(
          AppProfilesCompanion.insert(
            id: 'p1',
            displayName: 'Hafiz',
            band: 'std3',
            createdAt: now,
          ),
        );

    await db.into(db.nodeProgress).insert(
          NodeProgressCompanion.insert(
            profileId: 'p1',
            nodeId: 'P3.FRAC.EQUAL.01',
            updatedAt: now,
          ),
        );

    final profiles = await db.select(db.appProfiles).get();
    final progress = await db.select(db.nodeProgress).get();
    expect(profiles.single.displayName, 'Hafiz');
    expect(progress.single.nodeId, 'P3.FRAC.EQUAL.01');
  });
}

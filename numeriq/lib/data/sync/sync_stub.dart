import 'dart:convert';

import 'package:drift/drift.dart';

import '../db/app_database.dart';

/// Placeholder sync engine for MVP.
/// When online, drains outbox and pretends server ack (no Nest API in repo).
class SyncStub {
  SyncStub(this.db);

  final AppDatabase db;

  Future<void> enqueue(Map<String, dynamic> event) async {
    await db.into(db.syncOutbox).insert(
          SyncOutboxCompanion.insert(
            payloadJson: jsonEncode(event),
            createdAt: DateTime.now().toUtc(),
          ),
        );
  }

  Future<SyncResult> trySync({required bool isOnline}) async {
    if (!isOnline) {
      return SyncResult(
        synced: 0,
        pending: await pendingCount(),
        message: 'offline',
      );
    }

    final pending = await (db.select(db.syncOutbox)
          ..where((t) => t.synced.equals(false)))
        .get();

    for (final row in pending) {
      // Server-wins merge stub: mark local outbox synced.
      await (db.update(db.syncOutbox)..where((t) => t.id.equals(row.id))).write(
        const SyncOutboxCompanion(synced: Value(true)),
      );
    }

    return SyncResult(
      synced: pending.length,
      pending: 0,
      message: 'ok',
    );
  }

  Future<int> pendingCount() async {
    final rows = await (db.select(db.syncOutbox)
          ..where((t) => t.synced.equals(false)))
        .get();
    return rows.length;
  }
}

class SyncResult {
  SyncResult({
    required this.synced,
    required this.pending,
    required this.message,
  });

  final int synced;
  final int pending;
  final String message;
}

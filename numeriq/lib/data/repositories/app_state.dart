import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

import '../../content/content_loader.dart';
import '../../content/mastery_engine.dart';
import '../../content/models.dart';
import '../../core/accessibility/a11y_settings.dart';
import '../../core/theme/tokens.dart';
import '../db/app_database.dart';
import '../sync/sync_stub.dart';

final databaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase.connect();
  ref.onDispose(db.close);
  return db;
});

final contentProvider = Provider<ContentRepository>((ref) => ContentRepository());

final appControllerProvider =
    StateNotifierProvider<AppController, AppViewState>((ref) {
  return AppController(
    db: ref.watch(databaseProvider),
    content: ref.watch(contentProvider),
  );
});

class AppViewState {
  const AppViewState({
    this.ready = false,
    this.onboardingDone = false,
    this.consentAccepted = false,
    this.locale = 'ms',
    this.activeProfileId,
    this.profiles = const [],
    this.progress = const {},
    this.sessions = const [],
    this.a11y = const A11ySettings(),
    this.isOnline = true,
    this.pendingSync = 0,
    this.nodes = const [],
    this.lastSyncMessage,
  });

  final bool ready;
  final bool onboardingDone;
  final bool consentAccepted;
  final String locale;
  final String? activeProfileId;
  final List<AppProfile> profiles;
  final Map<String, NodeProgressData> progress;
  final List<SessionLogData> sessions;
  final A11ySettings a11y;
  final bool isOnline;
  final int pendingSync;
  final List<TopicNode> nodes;
  final String? lastSyncMessage;

  AppProfile? get activeProfile {
    final id = activeProfileId;
    if (id == null) return null;
    try {
      return profiles.firstWhere((p) => p.id == id);
    } catch (_) {
      return profiles.isEmpty ? null : profiles.first;
    }
  }

  AppViewState copyWith({
    bool? ready,
    bool? onboardingDone,
    bool? consentAccepted,
    String? locale,
    String? activeProfileId,
    List<AppProfile>? profiles,
    Map<String, NodeProgressData>? progress,
    List<SessionLogData>? sessions,
    A11ySettings? a11y,
    bool? isOnline,
    int? pendingSync,
    List<TopicNode>? nodes,
    String? lastSyncMessage,
    bool clearActiveProfile = false,
  }) {
    return AppViewState(
      ready: ready ?? this.ready,
      onboardingDone: onboardingDone ?? this.onboardingDone,
      consentAccepted: consentAccepted ?? this.consentAccepted,
      locale: locale ?? this.locale,
      activeProfileId:
          clearActiveProfile ? activeProfileId : activeProfileId ?? this.activeProfileId,
      profiles: profiles ?? this.profiles,
      progress: progress ?? this.progress,
      sessions: sessions ?? this.sessions,
      a11y: a11y ?? this.a11y,
      isOnline: isOnline ?? this.isOnline,
      pendingSync: pendingSync ?? this.pendingSync,
      nodes: nodes ?? this.nodes,
      lastSyncMessage: lastSyncMessage ?? this.lastSyncMessage,
    );
  }
}

class AppProfile {
  AppProfile({
    required this.id,
    required this.displayName,
    required this.band,
    required this.avatarKey,
    required this.xp,
    required this.streakDays,
    this.lastActiveAt,
  });

  final String id;
  final String displayName;
  final String band;
  final String avatarKey;
  final int xp;
  final int streakDays;
  final DateTime? lastActiveAt;
}

class NodeProgressData {
  NodeProgressData({
    required this.nodeId,
    required this.mastery,
    required this.attempts,
    required this.correct,
    required this.recentResults,
    required this.secondsSpent,
    required this.status,
  });

  final String nodeId;
  final double mastery;
  final int attempts;
  final int correct;
  final List<bool> recentResults;
  final int secondsSpent;
  final String status;
}

class SessionLogData {
  SessionLogData({
    required this.profileId,
    required this.nodeId,
    required this.secondsSpent,
    required this.sessionAccuracy,
    required this.action,
    required this.xpEarned,
    required this.completedAt,
  });

  final String profileId;
  final String nodeId;
  final int secondsSpent;
  final double sessionAccuracy;
  final String action;
  final int xpEarned;
  final DateTime completedAt;
}

class AppController extends StateNotifier<AppViewState> {
  AppController({
    required this.db,
    required this.content,
  }) : sync = SyncStub(db),
       super(const AppViewState()) {
    _bootstrap();
  }

  final AppDatabase db;
  final ContentRepository content;
  final SyncStub sync;
  final _uuid = const Uuid();
  final masteryEngine = MasteryEngine();

  Future<void> _bootstrap() async {
    await content.load();
    final prefs = await SharedPreferences.getInstance();
    final onboardingDone = prefs.getBool('onboardingDone') ?? false;
    final consent = prefs.getBool('consentAccepted') ?? false;
    final locale = prefs.getString('locale') ?? 'ms';
    final activeId = prefs.getString('activeProfileId');
    final a11yRaw = prefs.getString('a11y');
    final a11y = a11yRaw == null
        ? const A11ySettings()
        : A11ySettings.fromJson(jsonDecode(a11yRaw) as Map<String, dynamic>);

    await _ensureStarterProgress();

    state = state.copyWith(
      ready: true,
      onboardingDone: onboardingDone,
      consentAccepted: consent,
      locale: locale,
      activeProfileId: activeId,
      a11y: a11y,
      nodes: content.nodes,
      profiles: await _loadProfiles(),
      pendingSync: await sync.pendingCount(),
    );

    if (activeId != null) {
      await refreshProgress(activeId);
    }
  }

  Future<void> _ensureStarterProgress() async {}

  Future<List<AppProfile>> _loadProfiles() async {
    final rows = await db.select(db.appProfiles).get();
    return rows
        .map(
          (r) => AppProfile(
            id: r.id,
            displayName: r.displayName,
            band: r.band,
            avatarKey: r.avatarKey,
            xp: r.xp,
            streakDays: r.streakDays,
            lastActiveAt: r.lastActiveAt,
          ),
        )
        .toList();
  }

  Future<void> acceptConsent() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('consentAccepted', true);
    state = state.copyWith(consentAccepted: true);
  }

  Future<void> setLocale(String locale) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('locale', locale);
    state = state.copyWith(locale: locale);
  }

  Future<void> updateA11y(A11ySettings a11y) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('a11y', jsonEncode(a11y.toJson()));
    state = state.copyWith(a11y: a11y);
  }

  Future<void> completeOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('onboardingDone', true);
    state = state.copyWith(onboardingDone: true);
  }

  Future<AppProfile> createProfile({
    required String name,
    required String band,
    String avatarKey = 'star',
  }) async {
    final id = _uuid.v4();
    final now = DateTime.now().toUtc();
    await db.into(db.appProfiles).insert(
          AppProfilesCompanion.insert(
            id: id,
            displayName: name,
            band: band,
            avatarKey: Value(avatarKey),
            createdAt: now,
            lastActiveAt: Value(now),
          ),
        );

    for (final node in content.nodes) {
      final unlocked = node.prerequisites.isEmpty || node.band == band;
      final availableForBand = _bandRank(node.band) <= _bandRank(band);
      await db.into(db.nodeProgress).insert(
            NodeProgressCompanion.insert(
              profileId: id,
              nodeId: node.id,
              status: Value(
                availableForBand && unlocked ? 'available' : 'locked',
              ),
              updatedAt: now,
            ),
            mode: InsertMode.insertOrIgnore,
          );
    }

    // Unlock first node of selected band always.
    final first = content.nodesForBand(band).firstOrNull;
    if (first != null) {
      await (db.update(db.nodeProgress)
            ..where((t) => t.profileId.equals(id) & t.nodeId.equals(first.id)))
          .write(NodeProgressCompanion(
        status: const Value('available'),
        updatedAt: Value(now),
      ));
    }

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('activeProfileId', id);
    await prefs.setBool('onboardingDone', true);

    final profiles = await _loadProfiles();
    state = state.copyWith(
      profiles: profiles,
      activeProfileId: id,
      onboardingDone: true,
    );
    await refreshProgress(id);
    await sync.enqueue({
      'type': 'profile_created',
      'profileId': id,
      'band': band,
      'at': now.toIso8601String(),
    });
    return profiles.firstWhere((p) => p.id == id);
  }

  int _bandRank(String band) => NqBands.ordered.indexOf(band);

  Future<void> switchProfile(String id) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('activeProfileId', id);
    state = state.copyWith(activeProfileId: id);
    await refreshProgress(id);
  }

  Future<void> refreshProgress(String profileId) async {
    final rows = await (db.select(db.nodeProgress)
          ..where((t) => t.profileId.equals(profileId)))
        .get();
    final map = <String, NodeProgressData>{};
    for (final r in rows) {
      final recent = (jsonDecode(r.recentResultsJson) as List)
          .map((e) => e == true || e == 1)
          .cast<bool>()
          .toList();
      map[r.nodeId] = NodeProgressData(
        nodeId: r.nodeId,
        mastery: r.mastery,
        attempts: r.attempts,
        correct: r.correct,
        recentResults: recent,
        secondsSpent: r.secondsSpent,
        status: r.status,
      );
    }

    final sessions = await (db.select(db.sessionLogs)
          ..where((t) => t.profileId.equals(profileId))
          ..orderBy([(t) => OrderingTerm.desc(t.completedAt)]))
        .get();

    state = state.copyWith(
      progress: map,
      sessions: sessions
          .map(
            (s) => SessionLogData(
              profileId: s.profileId,
              nodeId: s.nodeId,
              secondsSpent: s.secondsSpent,
              sessionAccuracy: s.sessionAccuracy,
              action: s.action,
              xpEarned: s.xpEarned,
              completedAt: s.completedAt,
            ),
          )
          .toList(),
      profiles: await _loadProfiles(),
      pendingSync: await sync.pendingCount(),
    );
  }

  String nodeStatus(String nodeId) {
    final p = state.progress[nodeId];
    if (p != null) return p.status;
    final node = content.nodeById(nodeId);
    if (node == null) return 'locked';
    if (node.prerequisites.isEmpty) return 'available';
    return 'locked';
  }

  Future<LessonResult> recordLessonResult({
    required String nodeId,
    required List<bool> probeResults,
    required int secondsSpent,
  }) async {
    final profile = state.activeProfile;
    if (profile == null) {
      throw StateError('No active profile');
    }

    final existing = state.progress[nodeId];
    final recent = [...(existing?.recentResults ?? <bool>[]), ...probeResults];
    final accuracy = probeResults.isEmpty
        ? 0.0
        : probeResults.where((e) => e).length / probeResults.length;
    final rolling = masteryEngine.rollingAccuracy(recent);
    final mastered = masteryEngine.isMastered(recent);
    final action = masteryEngine.suggest(
      recentResults: recent,
      sessionAccuracy: accuracy,
    );

    final xp = _xpFor(
      band: profile.band,
      accuracy: accuracy,
      mastered: mastered,
      action: action,
    );

    final now = DateTime.now().toUtc();
    final status = mastered
        ? 'mastered'
        : action == MasteryAction.catchUp
            ? 'remedial'
            : 'in_progress';

    await db.into(db.nodeProgress).insertOnConflictUpdate(
          NodeProgressCompanion.insert(
            profileId: profile.id,
            nodeId: nodeId,
            mastery: Value(rolling),
            attempts: Value((existing?.attempts ?? 0) + probeResults.length),
            correct: Value(
              (existing?.correct ?? 0) + probeResults.where((e) => e).length,
            ),
            recentResultsJson: Value(jsonEncode(recent)),
            secondsSpent: Value((existing?.secondsSpent ?? 0) + secondsSpent),
            status: Value(status),
            updatedAt: now,
          ),
        );

    await db.into(db.sessionLogs).insert(
          SessionLogsCompanion.insert(
            profileId: profile.id,
            nodeId: nodeId,
            secondsSpent: secondsSpent,
            sessionAccuracy: accuracy,
            action: action.name,
            xpEarned: Value(xp),
            completedAt: now,
          ),
        );

    final streak = _nextStreak(profile.lastActiveAt, profile.streakDays, now);
    await (db.update(db.appProfiles)..where((t) => t.id.equals(profile.id)))
        .write(
      AppProfilesCompanion(
        xp: Value(profile.xp + xp),
        streakDays: Value(streak),
        lastActiveAt: Value(now),
      ),
    );

    if (mastered) {
      await _unlockDependents(profile.id, nodeId);
    }

    await sync.enqueue({
      'type': 'lesson_result',
      'profileId': profile.id,
      'nodeId': nodeId,
      'mastery': rolling,
      'action': action.name,
      'at': now.toIso8601String(),
    });

    await refreshProgress(profile.id);

    final lesson = await content.loadLesson(content.nodeById(nodeId)!);
    return LessonResult(
      action: action,
      mastery: rolling,
      xpEarned: xp,
      learned: lesson.wrapTips['learned'] ?? const {},
      review: lesson.wrapTips['review'] ?? const {},
    );
  }

  Future<void> _unlockDependents(String profileId, String masteredId) async {
    final now = DateTime.now().toUtc();
    for (final node in content.nodes) {
      if (!node.prerequisites.contains(masteredId)) continue;
      final prereqOk = node.prerequisites.every((p) {
        final st = state.progress[p]?.status;
        return st == 'mastered';
      });
      // Also unlock if this mastered node was the only blocker remaining.
      final almost = node.prerequisites.every((p) {
        if (p == masteredId) return true;
        return state.progress[p]?.status == 'mastered';
      });
      if (prereqOk || almost) {
        await (db.update(db.nodeProgress)
              ..where(
                (t) => t.profileId.equals(profileId) & t.nodeId.equals(node.id),
              ))
            .write(
          NodeProgressCompanion(
            status: const Value('available'),
            updatedAt: Value(now),
          ),
        );
      }
    }
  }

  int _xpFor({
    required String band,
    required double accuracy,
    required bool mastered,
    required MasteryAction action,
  }) {
    // Age-tuned: younger bands get sticker-like XP; older get cleaner XP.
    final base = switch (band) {
      NqBands.prasekolah => 8,
      NqBands.std1 => 10,
      NqBands.std2 => 12,
      _ => 14,
    };
    var xp = (base * (0.5 + accuracy)).round();
    if (mastered) xp += 10;
    if (action == MasteryAction.challengeMe) xp += 6;
    if (action == MasteryAction.catchUp) xp += 4; // comeback pride
    return xp;
  }

  int _nextStreak(DateTime? last, int current, DateTime now) {
    if (last == null) return 1;
    final lastDay = DateTime.utc(last.year, last.month, last.day);
    final today = DateTime.utc(now.year, now.month, now.day);
    final diff = today.difference(lastDay).inDays;
    if (diff == 0) return current == 0 ? 1 : current;
    if (diff == 1) return current + 1;
    return 1;
  }

  Future<void> setOnline(bool online) async {
    state = state.copyWith(isOnline: online);
    if (online) {
      await runSync();
    }
  }

  Future<void> runSync() async {
    final result = await sync.trySync(isOnline: state.isOnline);
    state = state.copyWith(
      pendingSync: result.pending,
      lastSyncMessage: result.message == 'ok'
          ? 'synced:${result.synced}'
          : result.message,
    );
  }

  TopicNode? continueNode() {
    final profile = state.activeProfile;
    if (profile == null) return null;
    final bandNodes = content.nodesForBand(profile.band);
    for (final n in bandNodes) {
      final st = nodeStatus(n.id);
      if (st == 'in_progress' || st == 'remedial' || st == 'available') {
        return n;
      }
    }
    for (final n in content.nodes) {
      final st = nodeStatus(n.id);
      if (st == 'available' || st == 'in_progress') return n;
    }
    return bandNodes.isEmpty ? null : bandNodes.first;
  }
}

class LessonResult {
  LessonResult({
    required this.action,
    required this.mastery,
    required this.xpEarned,
    required this.learned,
    required this.review,
  });

  final MasteryAction action;
  final double mastery;
  final int xpEarned;
  final LocaleMap learned;
  final LocaleMap review;
}

extension<E> on List<E> {
  E? get firstOrNull => isEmpty ? null : first;
}

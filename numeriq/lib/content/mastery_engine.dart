/// Rolling mastery model (PRD §4.2).
/// Mastery if accuracy on last N probes ≥ 80% and attempts ≥ minAttempts.
class MasteryEngine {
  MasteryEngine({
    this.window = 8,
    this.threshold = 0.8,
    this.minAttempts = 4,
  });

  final int window;
  final double threshold;
  final int minAttempts;

  double rollingAccuracy(List<bool> recentResults) {
    if (recentResults.isEmpty) return 0;
    final slice = recentResults.length <= window
        ? recentResults
        : recentResults.sublist(recentResults.length - window);
    final correct = slice.where((e) => e).length;
    return correct / slice.length;
  }

  bool isMastered(List<bool> recentResults) {
    if (recentResults.length < minAttempts) return false;
    return rollingAccuracy(recentResults) >= threshold;
  }

  /// Adaptive branch suggestion after a session.
  MasteryAction suggest({
    required List<bool> recentResults,
    required double sessionAccuracy,
  }) {
    final mastered = isMastered(recentResults);
    final rolling = rollingAccuracy(recentResults);

    if (mastered && rolling >= 0.9 && sessionAccuracy >= 0.9) {
      return MasteryAction.challengeMe;
    }
    if (mastered) {
      return MasteryAction.levelUp;
    }
    if (rolling < 0.5 || sessionAccuracy < 0.5) {
      return MasteryAction.catchUp;
    }
    return MasteryAction.practice;
  }
}

enum MasteryAction {
  levelUp,
  practice,
  catchUp,
  challengeMe,
}

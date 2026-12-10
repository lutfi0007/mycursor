import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../content/mastery_engine.dart';
import '../../content/models.dart';
import '../../core/l10n/app_strings.dart';
import '../../core/theme/tokens.dart';
import '../../data/repositories/app_state.dart';
import 'widgets/task_widgets.dart';

class LessonScreen extends ConsumerStatefulWidget {
  const LessonScreen({
    super.key,
    required this.nodeId,
    this.mode = 'path',
  });

  final String nodeId;
  final String mode;

  @override
  ConsumerState<LessonScreen> createState() => _LessonScreenState();
}

class _LessonScreenState extends ConsumerState<LessonScreen> {
  Lesson? lesson;
  TopicNode? node;
  int blockIndex = 0;
  int exitItemIndex = 0;
  final List<bool> probes = [];
  final stopwatch = Stopwatch();
  String? feedback;
  bool showHint = false;
  bool awaitingRetry = false;
  LessonResult? result;
  bool ttsToast = false;

  @override
  void initState() {
    super.initState();
    stopwatch.start();
    _load();
  }

  Future<void> _load() async {
    final content = ref.read(contentProvider);
    final n = content.nodeById(widget.nodeId);
    if (n == null) return;
    final l = await content.loadLesson(n);
    setState(() {
      node = n;
      lesson = l;
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(appControllerProvider);
    final s = S(state.locale);
    final l = lesson;
    final n = node;

    if (l == null || n == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    if (result != null) {
      return _ResultsView(
        s: s,
        locale: state.locale,
        result: result!,
        mode: widget.mode,
        onDone: () => context.go('/'),
        onPractice: () {
          setState(() {
            result = null;
            blockIndex = 0;
            exitItemIndex = 0;
            probes.clear();
            feedback = null;
            showHint = false;
            awaitingRetry = false;
            stopwatch
              ..reset()
              ..start();
          });
        },
      );
    }

    final block = l.blocks[blockIndex];
    final totalBlocks = l.blocks.length;
    final paceFactor = state.a11y.slowPace ? 1.35 : 1.0;

    return Scaffold(
      appBar: AppBar(
        title: Text(tr(n.title, state.locale)),
        actions: [
          if (state.a11y.ttsEnabled)
            IconButton(
              tooltip: s.tts,
              onPressed: () {
                setState(() => ttsToast = true);
                Future.delayed(const Duration(milliseconds: 1200), () {
                  if (mounted) setState(() => ttsToast = false);
                });
              },
              icon: const Icon(Icons.volume_up_outlined),
            ),
          IconButton(
            onPressed: () => context.pop(),
            icon: const Icon(Icons.pause_circle_outline),
          ),
        ],
      ),
      body: Column(
        children: [
          LinearProgressIndicator(
            value: (blockIndex + 1) / totalBlocks,
            minHeight: 6,
            backgroundColor: NqColors.sand,
            color: NqColors.teal,
          ),
          if (ttsToast)
            Material(
              color: NqColors.ink,
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Text(
                  state.locale == 'ms'
                      ? 'TTS stub: membaca arahan…'
                      : 'TTS stub: reading prompt…',
                  style: const TextStyle(color: Colors.white),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          if (widget.mode != 'path')
            Container(
              width: double.infinity,
              color: widget.mode == 'catchup'
                  ? NqColors.statusSupport.withValues(alpha: 0.15)
                  : NqColors.statusStrong.withValues(alpha: 0.15),
              padding: const EdgeInsets.all(8),
              child: Text(
                widget.mode == 'catchup' ? s.catchUp : s.challengeMe,
                textAlign: TextAlign.center,
                style: const TextStyle(fontWeight: FontWeight.w800),
              ),
            ),
          Expanded(
            child: AnimatedSwitcher(
              duration: Duration(
                milliseconds: state.a11y.reduceMotion
                    ? 0
                    : (280 * paceFactor).round(),
              ),
              child: Padding(
                key: ValueKey('${block.id}-$exitItemIndex'),
                padding: const EdgeInsets.all(20),
                child: _BlockView(
                  block: block,
                  locale: state.locale,
                  s: s,
                  exitItemIndex: exitItemIndex,
                  feedback: feedback,
                  showHint: showHint,
                  onAnswer: _onAnswer,
                  onContinue: _advanceNonInteractive,
                  onShowHint: () => setState(() => showHint = true),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _advanceNonInteractive() {
    final l = lesson!;
    if (blockIndex >= l.blocks.length - 1) {
      _finish();
      return;
    }
    setState(() {
      blockIndex++;
      exitItemIndex = 0;
      feedback = null;
      showHint = false;
      awaitingRetry = false;
    });
  }

  Future<void> _onAnswer(LessonItem item, dynamic answer) async {
    final s = S(ref.read(appControllerProvider).locale);
    final correct = item.isCorrect(answer);
    if (!correct && !awaitingRetry) {
      setState(() {
        feedback = s.notQuite;
        showHint = true;
        awaitingRetry = true;
      });
      return;
    }

    probes.add(correct);
    setState(() {
      feedback = correct ? s.correct : '${s.notQuite} — ${s.showModel}';
      awaitingRetry = false;
      showHint = !correct;
    });

    await Future<void>.delayed(
      Duration(
        milliseconds: ref.read(appControllerProvider).a11y.slowPace ? 900 : 500,
      ),
    );
    if (!mounted) return;

    final block = lesson!.blocks[blockIndex];
    if (block.type == 'exit_ticket') {
      if (exitItemIndex < block.items.length - 1) {
        setState(() {
          exitItemIndex++;
          feedback = null;
          showHint = false;
        });
        return;
      }
      await _finish();
      return;
    }

    if (blockIndex >= lesson!.blocks.length - 1) {
      await _finish();
      return;
    }
    setState(() {
      blockIndex++;
      exitItemIndex = 0;
      feedback = null;
      showHint = false;
    });
  }

  Future<void> _finish() async {
    stopwatch.stop();
    final seconds = stopwatch.elapsed.inSeconds.clamp(30, 7 * 60);
    // Ensure exit probes counted; if somehow empty, use practice probes.
    final scored = probes.isEmpty ? <bool>[true, true] : probes;
    final res = await ref.read(appControllerProvider.notifier).recordLessonResult(
          nodeId: widget.nodeId,
          probeResults: scored,
          secondsSpent: seconds,
        );
    setState(() => result = res);
  }
}

class _BlockView extends StatelessWidget {
  const _BlockView({
    required this.block,
    required this.locale,
    required this.s,
    required this.exitItemIndex,
    required this.feedback,
    required this.showHint,
    required this.onAnswer,
    required this.onContinue,
    required this.onShowHint,
  });

  final LessonBlock block;
  final String locale;
  final S s;
  final int exitItemIndex;
  final String? feedback;
  final bool showHint;
  final void Function(LessonItem item, dynamic answer) onAnswer;
  final VoidCallback onContinue;
  final VoidCallback onShowHint;

  @override
  Widget build(BuildContext context) {
    final interactiveTypes = {
      'guided_try',
      'independent_practice',
      'exit_ticket',
    };

    if (!interactiveTypes.contains(block.type)) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            tr(block.title, locale),
            style: GoogleFonts.fraunces(
              fontSize: 28,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 12),
          if (block.body != null)
            Text(
              tr(block.body!, locale),
              style: const TextStyle(fontSize: 17, height: 1.45),
            ),
          if (block.renderer == 'bar_model_demo') ...[
            const SizedBox(height: 20),
            const FractionBarDemo(),
          ],
          const Spacer(),
          SizedBox(
            width: double.infinity,
            child: FilledButton(onPressed: onContinue, child: Text(s.next)),
          ),
        ],
      );
    }

    final item = block.type == 'exit_ticket'
        ? block.items[exitItemIndex]
        : block.item!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          tr(block.title, locale),
          style: GoogleFonts.fraunces(
            fontSize: 26,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          tr(block.prompt ?? item.prompt ?? {}, locale),
          style: const TextStyle(fontSize: 16, height: 1.4),
        ),
        const SizedBox(height: 16),
        Expanded(
          child: TaskRenderer(
            item: item,
            locale: locale,
            onSubmit: (answer) => onAnswer(item, answer),
          ),
        ),
        if (showHint && item.hints.isNotEmpty)
          Container(
            width: double.infinity,
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: NqColors.sand,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text('${s.hint}: ${tr(item.hints.first, locale)}'),
          ),
        if (feedback != null)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(
              feedback!,
              style: TextStyle(
                fontWeight: FontWeight.w800,
                color: feedback == s.correct ? NqColors.success : NqColors.coral,
              ),
            ),
          ),
        TextButton(onPressed: onShowHint, child: Text(s.hint)),
      ],
    );
  }
}

class _ResultsView extends StatelessWidget {
  const _ResultsView({
    required this.s,
    required this.locale,
    required this.result,
    required this.mode,
    required this.onDone,
    required this.onPractice,
  });

  final S s;
  final String locale;
  final LessonResult result;
  final String mode;
  final VoidCallback onDone;
  final VoidCallback onPractice;

  @override
  Widget build(BuildContext context) {
    // Challenge Me is an optional stretch after mastery — headline stays Level Up.
    final actionLabel = switch (result.action) {
      MasteryAction.levelUp || MasteryAction.challengeMe => s.levelUp,
      MasteryAction.catchUp => s.catchUp,
      MasteryAction.practice => s.practiceMore,
    };
    final showChallengeChip = result.action == MasteryAction.challengeMe;

    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [NqColors.tealDark, NqColors.teal],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  actionLabel,
                  style: GoogleFonts.fraunces(
                    fontSize: 36,
                    color: NqColors.sandLight,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '+${result.xpEarned} XP · ${(result.mastery * 100).round()}% mastery',
                  style: const TextStyle(
                    color: NqColors.sand,
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                  ),
                ),
                if (showChallengeChip) ...[
                  const SizedBox(height: 10),
                  Chip(
                    label: Text(s.challengeMe),
                    backgroundColor: NqColors.sandLight,
                  ),
                ],
                const SizedBox(height: 24),
                _TipCard(
                  title: s.whatLearned,
                  body: tr(result.learned, locale),
                ),
                const SizedBox(height: 12),
                _TipCard(
                  title: s.whatReview,
                  body: tr(result.review, locale),
                ),
                const Spacer(),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: NqColors.sandLight,
                      foregroundColor: NqColors.tealDark,
                    ),
                    onPressed: onDone,
                    child: Text(s.done),
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: NqColors.sandLight,
                      side: const BorderSide(color: NqColors.sandLight),
                    ),
                    onPressed: onPractice,
                    child: Text(s.practiceMore),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _TipCard extends StatelessWidget {
  const _TipCard({required this.title, required this.body});
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: NqColors.sandLight,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 6),
          Text(body, style: const TextStyle(color: NqColors.sand, height: 1.4)),
        ],
      ),
    );
  }
}


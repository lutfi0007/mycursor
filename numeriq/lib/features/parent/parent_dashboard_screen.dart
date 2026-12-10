import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../content/models.dart';
import '../../core/l10n/app_strings.dart';
import '../../core/theme/tokens.dart';
import '../../data/repositories/app_state.dart';

class ParentDashboardScreen extends ConsumerStatefulWidget {
  const ParentDashboardScreen({super.key});

  @override
  ConsumerState<ParentDashboardScreen> createState() =>
      _ParentDashboardScreenState();
}

class _ParentDashboardScreenState extends ConsumerState<ParentDashboardScreen> {
  bool unlocked = false;
  final pinCtrl = TextEditingController();

  @override
  void dispose() {
    pinCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(appControllerProvider);
    final s = S(state.locale);

    if (!unlocked) {
      return Scaffold(
        appBar: AppBar(title: Text(s.parent)),
        body: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                s.parentGate,
                style: GoogleFonts.fraunces(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: pinCtrl,
                obscureText: true,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'PIN',
                ),
              ),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: () {
                  if (pinCtrl.text.trim() == '1234') {
                    setState(() => unlocked = true);
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('PIN stub is 1234')),
                    );
                  }
                },
                child: Text(s.start),
              ),
            ],
          ),
        ),
      );
    }

    final minutes = state.sessions.fold<int>(0, (a, b) => a + b.secondsSpent) ~/
        60;
    final strengths = <TopicNode>[];
    final inProgress = <TopicNode>[];
    final support = <TopicNode>[];

    for (final node in state.nodes) {
      final p = state.progress[node.id];
      if (p == null || p.attempts == 0) continue;
      if (p.status == 'mastered' || p.mastery >= 0.8) {
        strengths.add(node);
      } else if (p.status == 'remedial' || p.mastery < 0.5) {
        support.add(node);
      } else {
        inProgress.add(node);
      }
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(s.parent),
        actions: [
          TextButton(
            onPressed: () =>
                ref.read(appControllerProvider.notifier).runSync(),
            child: Text(s.syncNow),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            state.activeProfile?.displayName ?? '',
            style: GoogleFonts.fraunces(
              fontSize: 28,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _Metric(
                  label: s.minutesThisWeek,
                  value: '$minutes',
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _Metric(
                  label: s.sessions,
                  value: '${state.sessions.length}',
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            state.locale == 'ms'
                ? 'Sync: ${state.isOnline ? 'dalam talian' : 'offline'} · pending ${state.pendingSync}'
                : 'Sync: ${state.isOnline ? 'online' : 'offline'} · pending ${state.pendingSync}',
            style: const TextStyle(color: NqColors.inkMuted),
          ),
          const SizedBox(height: 18),
          _Section(
            title: s.strengths,
            color: NqColors.statusStrong,
            nodes: strengths,
            locale: state.locale,
            progress: state.progress,
          ),
          _Section(
            title: s.inProgress,
            color: NqColors.statusProgress,
            nodes: inProgress,
            locale: state.locale,
            progress: state.progress,
          ),
          _Section(
            title: s.needsSupport,
            color: NqColors.statusSupport,
            nodes: support,
            locale: state.locale,
            progress: state.progress,
          ),
          const SizedBox(height: 12),
          Text(
            s.recommendations,
            style: GoogleFonts.fraunces(
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            support.isNotEmpty
                ? (state.locale == 'ms'
                    ? 'Bincang “kongsi adil” di rumah menggunakan roti/kuih — tanpa tekanan peperiksaan.'
                    : 'Talk about “fair shares” at home using roti/kuih — no exam pressure.')
                : (state.locale == 'ms'
                    ? 'Teruskan sesi 5–7 minit. Sasaran: 4 sesi minggu ini.'
                    : 'Keep 5–7 minute sessions. Goal: 4 sessions this week.'),
          ),
        ],
      ),
    );
  }
}

class _Metric extends StatelessWidget {
  const _Metric({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: NqColors.card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFD8CFC0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: GoogleFonts.fraunces(
              fontSize: 28,
              fontWeight: FontWeight.w700,
            ),
          ),
          Text(label, style: const TextStyle(color: NqColors.inkMuted)),
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({
    required this.title,
    required this.color,
    required this.nodes,
    required this.locale,
    required this.progress,
  });

  final String title;
  final Color color;
  final List<TopicNode> nodes;
  final String locale;
  final Map<String, NodeProgressData> progress;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.w800,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 6),
          if (nodes.isEmpty)
            Text(
              locale == 'ms' ? 'Tiada lagi' : 'None yet',
              style: const TextStyle(color: NqColors.inkMuted),
            ),
          for (final n in nodes)
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(tr(n.title, locale)),
              subtitle: Text(
                '${((progress[n.id]?.mastery ?? 0) * 100).round()}% · ${(progress[n.id]?.secondsSpent ?? 0) ~/ 60} min',
              ),
              leading: Icon(Icons.circle, size: 12, color: color),
            ),
        ],
      ),
    );
  }
}

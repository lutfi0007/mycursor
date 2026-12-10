import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../content/models.dart';
import '../../core/l10n/app_strings.dart';
import '../../core/theme/tokens.dart';
import '../../data/repositories/app_state.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(appControllerProvider);
    final s = S(state.locale);
    final profile = state.activeProfile;
    final node = ref.read(appControllerProvider.notifier).continueNode();
    final mastery = node == null ? 0.0 : state.progress[node.id]?.mastery ?? 0;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFD9E8E4), NqColors.surface, NqColors.sandLight],
          ),
        ),
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
            children: [
              Row(
                children: [
                  InkWell(
                    onTap: () => context.push('/profiles'),
                    borderRadius: BorderRadius.circular(24),
                    child: CircleAvatar(
                      radius: 22,
                      backgroundColor: NqColors.teal,
                      child: Text(
                        () {
                          final name = profile?.displayName ?? '?';
                          return name.isEmpty ? '?' : name.substring(0, 1);
                        }(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          profile?.displayName ?? s.appName,
                          style: GoogleFonts.fraunces(
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        if (profile != null)
                          Text(
                            NqBands.label(profile.band, state.locale),
                            style: TextStyle(
                              color: NqColors.inkMuted,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                      ],
                    ),
                  ),
                  SegmentedButton<String>(
                    style: ButtonStyle(
                      visualDensity: VisualDensity.compact,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    segments: const [
                      ButtonSegment(value: 'ms', label: Text('BM')),
                      ButtonSegment(value: 'en', label: Text('EN')),
                    ],
                    selected: {state.locale},
                    onSelectionChanged: (v) => ref
                        .read(appControllerProvider.notifier)
                        .setLocale(v.first),
                  ),
                  IconButton(
                    onPressed: () => context.push('/settings'),
                    icon: const Icon(Icons.settings_outlined),
                  ),
                ],
              ),
              const SizedBox(height: 22),
              Text(
                s.appName,
                style: GoogleFonts.fraunces(
                  fontSize: 40,
                  height: 1.05,
                  fontWeight: FontWeight.w700,
                  color: NqColors.tealDark,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                s.tagline,
                style: GoogleFonts.nunitoSans(
                  fontSize: 15,
                  color: NqColors.inkMuted,
                ),
              ),
              const SizedBox(height: 22),
              if (profile != null)
                Row(
                  children: [
                    _StatPill(
                      icon: Icons.star_rounded,
                      label: '${profile.xp} ${s.xp}',
                    ),
                    const SizedBox(width: 8),
                    _StatPill(
                      icon: Icons.local_fire_department_rounded,
                      label: '${profile.streakDays} ${s.streak}',
                    ),
                  ],
                ),
              const SizedBox(height: 18),
              if (node != null)
                _ContinueCard(
                  s: s,
                  locale: state.locale,
                  node: node,
                  mastery: mastery,
                  reduceMotion: state.a11y.reduceMotion,
                  onStart: () => context.push('/lesson/${node.id}'),
                ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: _ActionTile(
                      title: s.challengeMe,
                      subtitle: state.locale == 'ms'
                          ? 'Jika penguasaan tinggi'
                          : 'When mastery is high',
                      color: NqColors.statusStrong,
                      onTap: () {
                        if (node == null) return;
                        final m = state.progress[node.id]?.mastery ?? 0;
                        if (m >= 0.9) {
                          context.push('/lesson/${node.id}?mode=challenge');
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                state.locale == 'ms'
                                    ? 'Cabaran dibuka bila penguasaan ≥90%'
                                    : 'Challenge unlocks at ≥90% mastery',
                              ),
                            ),
                          );
                        }
                      },
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _ActionTile(
                      title: s.catchUp,
                      subtitle: state.locale == 'ms'
                          ? 'Persendirian & ringkas'
                          : 'Private & short',
                      color: NqColors.statusSupport,
                      onTap: () {
                        final remedial = state.progress.entries
                            .where((e) => e.value.status == 'remedial')
                            .map((e) => e.key)
                            .toList();
                        final id = remedial.isNotEmpty
                            ? remedial.first
                            : node?.id;
                        if (id == null) return;
                        context.push('/lesson/$id?mode=catchup');
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ContinueCard extends StatelessWidget {
  const _ContinueCard({
    required this.s,
    required this.locale,
    required this.node,
    required this.mastery,
    required this.reduceMotion,
    required this.onStart,
  });

  final S s;
  final String locale;
  final TopicNode node;
  final double mastery;
  final bool reduceMotion;
  final VoidCallback onStart;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: reduceMotion ? 1 : 0.92, end: 1),
      duration: Duration(milliseconds: reduceMotion ? 0 : 500),
      curve: Curves.easeOutBack,
      builder: (context, scale, child) =>
          Transform.scale(scale: scale, child: child),
      child: Material(
        color: NqColors.card,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
          side: const BorderSide(color: Color(0xFFD8CFC0)),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(22),
          onTap: onStart,
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Row(
              children: [
                SizedBox(
                  width: 64,
                  height: 64,
                  child: TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0, end: mastery.clamp(0, 1)),
                    duration: Duration(milliseconds: reduceMotion ? 0 : 700),
                    builder: (context, value, _) {
                      return Stack(
                        fit: StackFit.expand,
                        children: [
                          CircularProgressIndicator(
                            value: value <= 0 ? null : value,
                            strokeWidth: 7,
                            backgroundColor: NqColors.sand,
                            color: NqColors.teal,
                          ),
                          Center(
                            child: Text(
                              '${(value * 100).round()}%',
                              style: const TextStyle(
                                fontWeight: FontWeight.w800,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        s.continueLearning,
                        style: TextStyle(
                          color: NqColors.tealDark,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        tr(node.title, locale),
                        style: GoogleFonts.fraunces(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        '${node.estimateMinutes} min · ${NqBands.label(node.band, locale)}',
                        style: const TextStyle(color: NqColors.inkMuted),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.play_circle_fill, color: NqColors.teal, size: 36),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ActionTile extends StatelessWidget {
  const _ActionTile({
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: color.withValues(alpha: 0.12),
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  color: color,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: const TextStyle(fontSize: 12, color: NqColors.inkMuted),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatPill extends StatelessWidget {
  const _StatPill({required this.icon, required this.label});
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: NqColors.card,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: const Color(0xFFD8CFC0)),
      ),
      child: Row(
        children: [
          Icon(icon, size: 18, color: NqColors.coral),
          const SizedBox(width: 6),
          Text(label, style: const TextStyle(fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}

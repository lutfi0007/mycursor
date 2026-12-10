import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../content/models.dart';
import '../../core/l10n/app_strings.dart';
import '../../core/theme/tokens.dart';
import '../../data/repositories/app_state.dart';

class MapScreen extends ConsumerWidget {
  const MapScreen({super.key, this.practiceMode = false});

  final bool practiceMode;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(appControllerProvider);
    final s = S(state.locale);
    final controller = ref.read(appControllerProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: Text(practiceMode ? s.practice : s.map),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          for (final band in NqBands.ordered) ...[
            Padding(
              padding: const EdgeInsets.fromLTRB(4, 12, 4, 8),
              child: Text(
                NqBands.label(band, state.locale),
                style: GoogleFonts.fraunces(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: NqColors.tealDark,
                ),
              ),
            ),
            ...state.nodes.where((n) => n.band == band).map((node) {
              final status = controller.nodeStatus(node.id);
              final mastery = state.progress[node.id]?.mastery ?? 0;
              return _NodeTile(
                node: node,
                locale: state.locale,
                s: s,
                status: status,
                mastery: mastery,
                onTap: () => _openSheet(context, ref, node, status, s),
              );
            }),
          ],
        ],
      ),
    );
  }

  void _openSheet(
    BuildContext context,
    WidgetRef ref,
    TopicNode node,
    String status,
    S s,
  ) {
    final locale = ref.read(appControllerProvider).locale;
    showModalBottomSheet(
      context: context,
      showDragHandle: true,
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                tr(node.title, locale),
                style: GoogleFonts.fraunces(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              Text(tr(node.objective, locale)),
              if (node.glossary.isNotEmpty) ...[
                const SizedBox(height: 12),
                Text(
                  s.wordsToKnow,
                  style: const TextStyle(fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 8,
                  children: node.glossary
                      .map(
                        (g) => Chip(
                          label: Text(locale == 'ms' ? '${g.ms} · ${g.en}' : '${g.en} · ${g.ms}'),
                        ),
                      )
                      .toList(),
                ),
              ],
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: status == 'locked'
                      ? null
                      : () {
                          Navigator.pop(context);
                          context.push('/lesson/${node.id}');
                        },
                  child: Text(status == 'locked' ? s.locked : s.start),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _NodeTile extends StatelessWidget {
  const _NodeTile({
    required this.node,
    required this.locale,
    required this.s,
    required this.status,
    required this.mastery,
    required this.onTap,
  });

  final TopicNode node;
  final String locale;
  final S s;
  final String status;
  final double mastery;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final locked = status == 'locked';
    final color = switch (status) {
      'mastered' => NqColors.statusStrong,
      'remedial' => NqColors.statusSupport,
      'in_progress' => NqColors.statusProgress,
      'available' => NqColors.teal,
      _ => NqColors.inkMuted,
    };

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Material(
        color: locked ? const Color(0xFFECE7DF) : NqColors.card,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.15),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    locked
                        ? Icons.lock_outline
                        : status == 'mastered'
                            ? Icons.check_rounded
                            : Icons.route,
                    color: color,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        tr(node.title, locale),
                        style: const TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 16,
                        ),
                      ),
                      Text(
                        '${node.estimateMinutes} min · ${(mastery * 100).round()}%',
                        style: const TextStyle(
                          color: NqColors.inkMuted,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  switch (status) {
                    'mastered' => s.mastered,
                    'locked' => s.locked,
                    _ => s.available,
                  },
                  style: TextStyle(
                    color: color,
                    fontWeight: FontWeight.w700,
                    fontSize: 12,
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

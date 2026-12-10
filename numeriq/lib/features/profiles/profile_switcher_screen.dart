import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/l10n/app_strings.dart';
import '../../core/theme/tokens.dart';
import '../../data/repositories/app_state.dart';

class ProfileSwitcherScreen extends ConsumerStatefulWidget {
  const ProfileSwitcherScreen({super.key});

  @override
  ConsumerState<ProfileSwitcherScreen> createState() =>
      _ProfileSwitcherScreenState();
}

class _ProfileSwitcherScreenState extends ConsumerState<ProfileSwitcherScreen> {
  final nameCtrl = TextEditingController();
  String band = NqBands.std1;

  @override
  void dispose() {
    nameCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(appControllerProvider);
    final s = S(state.locale);

    return Scaffold(
      appBar: AppBar(title: Text(s.profiles)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              for (final p in state.profiles)
                InkWell(
                  onTap: () async {
                    await ref
                        .read(appControllerProvider.notifier)
                        .switchProfile(p.id);
                    if (context.mounted) context.pop();
                  },
                  borderRadius: BorderRadius.circular(18),
                  child: Container(
                    width: 140,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: p.id == state.activeProfileId
                          ? NqColors.teal.withValues(alpha: 0.12)
                          : NqColors.card,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: p.id == state.activeProfileId
                            ? NqColors.teal
                            : const Color(0xFFD8CFC0),
                        width: 1.5,
                      ),
                    ),
                    child: Column(
                      children: [
                        CircleAvatar(
                          backgroundColor: NqColors.teal,
                          child: Text(
                            p.displayName.isEmpty
                                ? '?'
                                : p.displayName.substring(0, 1).toUpperCase(),
                            style: const TextStyle(color: Colors.white),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          p.displayName,
                          style: const TextStyle(fontWeight: FontWeight.w800),
                        ),
                        Text(
                          NqBands.label(p.band, state.locale),
                          style: const TextStyle(
                            fontSize: 12,
                            color: NqColors.inkMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 24),
          Text(
            s.addProfile,
            style: GoogleFonts.fraunces(
              fontSize: 22,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: nameCtrl,
            decoration: InputDecoration(
              labelText: s.childName,
              border: const OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            children: NqBands.ordered.map((b) {
              return ChoiceChip(
                label: Text(NqBands.label(b, state.locale)),
                selected: band == b,
                onSelected: (_) => setState(() => band = b),
              );
            }).toList(),
          ),
          const SizedBox(height: 12),
          FilledButton(
            onPressed: () async {
              await ref.read(appControllerProvider.notifier).createProfile(
                    name: nameCtrl.text.trim().isEmpty
                        ? 'Aina'
                        : nameCtrl.text.trim(),
                    band: band,
                  );
              if (context.mounted) context.pop();
            },
            child: Text(s.addProfile),
          ),
        ],
      ),
    );
  }
}

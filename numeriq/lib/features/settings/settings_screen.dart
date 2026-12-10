import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/l10n/app_strings.dart';
import '../../core/theme/tokens.dart';
import '../../data/repositories/app_state.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(appControllerProvider);
    final s = S(state.locale);
    final a11y = state.a11y;

    return Scaffold(
      appBar: AppBar(title: Text(s.settings)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            s.language,
            style: GoogleFonts.fraunces(
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          SegmentedButton<String>(
            segments: const [
              ButtonSegment(value: 'ms', label: Text('Bahasa Melayu')),
              ButtonSegment(value: 'en', label: Text('English')),
            ],
            selected: {state.locale},
            onSelectionChanged: (v) =>
                ref.read(appControllerProvider.notifier).setLocale(v.first),
          ),
          const SizedBox(height: 20),
          Text(
            s.accessibility,
            style: GoogleFonts.fraunces(
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
          SwitchListTile(
            title: Text(s.dyslexiaFont),
            value: a11y.dyslexiaFont,
            onChanged: (v) => ref
                .read(appControllerProvider.notifier)
                .updateA11y(a11y.copyWith(dyslexiaFont: v)),
          ),
          SwitchListTile(
            title: Text(s.tts),
            value: a11y.ttsEnabled,
            onChanged: (v) => ref
                .read(appControllerProvider.notifier)
                .updateA11y(a11y.copyWith(ttsEnabled: v)),
          ),
          SwitchListTile(
            title: Text(s.highContrast),
            value: a11y.highContrast,
            onChanged: (v) => ref
                .read(appControllerProvider.notifier)
                .updateA11y(a11y.copyWith(highContrast: v)),
          ),
          SwitchListTile(
            title: Text(s.reduceMotion),
            value: a11y.reduceMotion,
            onChanged: (v) => ref
                .read(appControllerProvider.notifier)
                .updateA11y(a11y.copyWith(reduceMotion: v)),
          ),
          SwitchListTile(
            title: Text(s.slowPace),
            value: a11y.slowPace,
            onChanged: (v) => ref
                .read(appControllerProvider.notifier)
                .updateA11y(a11y.copyWith(slowPace: v)),
          ),
          const SizedBox(height: 12),
          Text(
            state.locale == 'ms' ? 'Mod rangkaian (ujian)' : 'Network mode (test)',
            style: GoogleFonts.fraunces(
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
          SwitchListTile(
            title: Text(state.isOnline ? 'Online' : 'Offline'),
            subtitle: Text(s.offlineBanner),
            value: state.isOnline,
            onChanged: (v) =>
                ref.read(appControllerProvider.notifier).setOnline(v),
          ),
          const SizedBox(height: 8),
          Text(
            // Brand shortlist comment for legal later: Aras / Sifir / Punca
            'Working name: NumeriQ',
            style: const TextStyle(color: NqColors.inkMuted),
          ),
        ],
      ),
    );
  }
}

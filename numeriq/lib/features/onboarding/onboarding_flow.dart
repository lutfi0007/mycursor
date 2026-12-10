import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/l10n/app_strings.dart';
import '../../core/theme/tokens.dart';
import '../../data/repositories/app_state.dart';

class OnboardingFlow extends ConsumerStatefulWidget {
  const OnboardingFlow({super.key});

  @override
  ConsumerState<OnboardingFlow> createState() => _OnboardingFlowState();
}

class _OnboardingFlowState extends ConsumerState<OnboardingFlow> {
  int step = 0;
  final nameCtrl = TextEditingController(text: 'Hafiz');
  String band = NqBands.std3;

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
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [NqColors.tealDark, NqColors.teal, Color(0xFF1A7A6D)],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: AnimatedSwitcher(
              duration: state.a11y.reduceMotion
                  ? Duration.zero
                  : const Duration(milliseconds: 350),
              child: switch (step) {
                0 => _Welcome(
                    key: const ValueKey(0),
                    s: s,
                    locale: state.locale,
                    onLocale: (l) =>
                        ref.read(appControllerProvider.notifier).setLocale(l),
                    onNext: () => setState(() => step = 1),
                  ),
                1 => _Consent(
                    key: const ValueKey(1),
                    s: s,
                    onBack: () => setState(() => step = 0),
                    onAgree: () async {
                      await ref
                          .read(appControllerProvider.notifier)
                          .acceptConsent();
                      setState(() => step = 2);
                    },
                  ),
                _ => _CreateProfile(
                    key: const ValueKey(2),
                    s: s,
                    locale: state.locale,
                    nameCtrl: nameCtrl,
                    band: band,
                    onBand: (b) => setState(() => band = b),
                    onCreate: () async {
                      await ref.read(appControllerProvider.notifier).createProfile(
                            name: nameCtrl.text.trim().isEmpty
                                ? 'Learner'
                                : nameCtrl.text.trim(),
                            band: band,
                          );
                    },
                  ),
              },
            ),
          ),
        ),
      ),
    );
  }
}

class _Welcome extends StatelessWidget {
  const _Welcome({
    super.key,
    required this.s,
    required this.locale,
    required this.onLocale,
    required this.onNext,
  });

  final S s;
  final String locale;
  final ValueChanged<String> onLocale;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Align(
          alignment: Alignment.centerRight,
          child: SegmentedButton<String>(
            segments: const [
              ButtonSegment(value: 'ms', label: Text('BM')),
              ButtonSegment(value: 'en', label: Text('EN')),
            ],
            selected: {locale},
            onSelectionChanged: (v) => onLocale(v.first),
          ),
        ),
        const Spacer(),
        Text(
          s.appName,
          style: GoogleFonts.fraunces(
            fontSize: 56,
            height: 1.0,
            fontWeight: FontWeight.w700,
            color: NqColors.sandLight,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          s.tagline,
          style: GoogleFonts.nunitoSans(
            fontSize: 18,
            color: NqColors.sand,
            height: 1.4,
          ),
        ),
        const SizedBox(height: 28),
        // Subtle path motif
        SizedBox(
          height: 72,
          child: CustomPaint(painter: _PathPainter(), size: Size.infinite),
        ),
        const Spacer(),
        SizedBox(
          width: double.infinity,
          child: FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: NqColors.sandLight,
              foregroundColor: NqColors.tealDark,
            ),
            onPressed: onNext,
            child: Text(s.getStarted),
          ),
        ),
      ],
    );
  }
}

class _Consent extends StatelessWidget {
  const _Consent({
    super.key,
    required this.s,
    required this.onBack,
    required this.onAgree,
  });

  final S s;
  final VoidCallback onBack;
  final VoidCallback onAgree;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        IconButton(
          onPressed: onBack,
          icon: const Icon(Icons.arrow_back, color: Colors.white),
        ),
        const SizedBox(height: 12),
        Text(
          s.parentalConsent,
          style: GoogleFonts.fraunces(
            fontSize: 32,
            color: NqColors.sandLight,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 16),
        Expanded(
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              s.consentBody,
              style: GoogleFonts.nunitoSans(
                color: NqColors.sandLight,
                fontSize: 16,
                height: 1.5,
              ),
            ),
          ),
        ),
        const SizedBox(height: 20),
        SizedBox(
          width: double.infinity,
          child: FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: NqColors.sandLight,
              foregroundColor: NqColors.tealDark,
            ),
            onPressed: onAgree,
            child: Text(s.iAgree),
          ),
        ),
      ],
    );
  }
}

class _CreateProfile extends StatelessWidget {
  const _CreateProfile({
    super.key,
    required this.s,
    required this.locale,
    required this.nameCtrl,
    required this.band,
    required this.onBand,
    required this.onCreate,
  });

  final S s;
  final String locale;
  final TextEditingController nameCtrl;
  final String band;
  final ValueChanged<String> onBand;
  final VoidCallback onCreate;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          s.createChild,
          style: GoogleFonts.fraunces(
            fontSize: 32,
            color: NqColors.sandLight,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 20),
        TextField(
          controller: nameCtrl,
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(
            labelText: s.childName,
            labelStyle: const TextStyle(color: NqColors.sand),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: NqColors.sand),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: Colors.white, width: 2),
            ),
          ),
        ),
        const SizedBox(height: 20),
        Text(
          s.chooseBand,
          style: GoogleFonts.nunitoSans(
            color: NqColors.sand,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: NqBands.ordered.map((b) {
            final selected = b == band;
            return ChoiceChip(
              label: Text(NqBands.label(b, locale)),
              selected: selected,
              onSelected: (_) => onBand(b),
              selectedColor: NqColors.sandLight,
              labelStyle: TextStyle(
                color: selected ? NqColors.tealDark : NqColors.ink,
                fontWeight: FontWeight.w700,
              ),
            );
          }).toList(),
        ),
        const Spacer(),
        SizedBox(
          width: double.infinity,
          child: FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: NqColors.sandLight,
              foregroundColor: NqColors.tealDark,
            ),
            onPressed: onCreate,
            child: Text(s.start),
          ),
        ),
      ],
    );
  }
}

class _PathPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = NqColors.sand.withValues(alpha: 0.55)
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke;
    final path = Path()
      ..moveTo(0, 40)
      ..cubicTo(40, 10, 80, 70, 120, 36)
      ..cubicTo(160, 8, 200, 60, 260, 28)
      ..cubicTo(300, 10, 340, 50, size.width, 24);
    canvas.drawPath(path, paint);
    for (final x in [24.0, 100.0, 180.0, 260.0]) {
      canvas.drawCircle(Offset(x, 36), 7, Paint()..color = NqColors.coral);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

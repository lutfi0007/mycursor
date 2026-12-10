import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../content/models.dart';
import '../../../core/theme/tokens.dart';

class TaskRenderer extends StatelessWidget {
  const TaskRenderer({
    super.key,
    required this.item,
    required this.locale,
    required this.onSubmit,
  });

  final LessonItem item;
  final String locale;
  final ValueChanged<dynamic> onSubmit;

  @override
  Widget build(BuildContext context) {
    switch (item.type) {
      case 'mcq':
      case 'explain_choice':
        return _McqTask(item: item, locale: locale, onSubmit: onSubmit);
      case 'multi_select':
        return _MultiSelectTask(item: item, locale: locale, onSubmit: onSubmit);
      case 'tap_count':
        return _TapCountTask(item: item, onSubmit: onSubmit);
      case 'bar_split':
        return _BarSplitTask(item: item, onSubmit: onSubmit);
      default:
        return Text('Unsupported item type: ${item.type}');
    }
  }
}

class FractionBarDemo extends StatelessWidget {
  const FractionBarDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _LabeledBar(label: '1/2', parts: 2, shaded: 1),
        const SizedBox(height: 12),
        _LabeledBar(label: '1/3', parts: 3, shaded: 1),
        const SizedBox(height: 12),
        _LabeledBar(label: '1/4', parts: 4, shaded: 1),
      ],
    );
  }
}

class _LabeledBar extends StatelessWidget {
  const _LabeledBar({
    required this.label,
    required this.parts,
    required this.shaded,
  });

  final String label;
  final int parts;
  final int shaded;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 40,
          child: Text(label, style: GoogleFonts.fraunces(fontWeight: FontWeight.w700)),
        ),
        Expanded(
          child: SizedBox(
            height: 36,
            child: CustomPaint(
              painter: _EqualBarPainter(parts: parts, shaded: shaded),
            ),
          ),
        ),
      ],
    );
  }
}

class _EqualBarPainter extends CustomPainter {
  _EqualBarPainter({required this.parts, required this.shaded});
  final int parts;
  final int shaded;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width / parts;
    for (var i = 0; i < parts; i++) {
      final rect = Rect.fromLTWH(i * w + 1, 0, w - 2, size.height);
      final paint = Paint()
        ..color = i < shaded ? NqColors.teal : NqColors.sand;
      canvas.drawRRect(
        RRect.fromRectAndRadius(rect, const Radius.circular(6)),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _EqualBarPainter oldDelegate) =>
      oldDelegate.parts != parts || oldDelegate.shaded != shaded;
}

class _McqTask extends StatelessWidget {
  const _McqTask({
    required this.item,
    required this.locale,
    required this.onSubmit,
  });

  final LessonItem item;
  final String locale;
  final ValueChanged<dynamic> onSubmit;

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        for (final c in item.choices)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: OutlinedButton(
              onPressed: () => onSubmit(c.id),
              style: OutlinedButton.styleFrom(
                alignment: Alignment.centerLeft,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              ),
              child: Text(tr(c.label, locale)),
            ),
          ),
      ],
    );
  }
}

class _MultiSelectTask extends StatefulWidget {
  const _MultiSelectTask({
    required this.item,
    required this.locale,
    required this.onSubmit,
  });

  final LessonItem item;
  final String locale;
  final ValueChanged<dynamic> onSubmit;

  @override
  State<_MultiSelectTask> createState() => _MultiSelectTaskState();
}

class _MultiSelectTaskState extends State<_MultiSelectTask> {
  final selected = <String>{};

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: ListView(
            children: [
              for (final c in widget.item.choices)
                CheckboxListTile(
                  value: selected.contains(c.id),
                  onChanged: (v) {
                    setState(() {
                      if (v == true) {
                        selected.add(c.id);
                      } else {
                        selected.remove(c.id);
                      }
                    });
                  },
                  title: Text(tr(c.label, widget.locale)),
                  controlAffinity: ListTileControlAffinity.leading,
                ),
            ],
          ),
        ),
        SizedBox(
          width: double.infinity,
          child: FilledButton(
            onPressed: selected.isEmpty
                ? null
                : () => widget.onSubmit(selected.toList()),
            child: const Text('OK'),
          ),
        ),
      ],
    );
  }
}

class _TapCountTask extends StatefulWidget {
  const _TapCountTask({required this.item, required this.onSubmit});
  final LessonItem item;
  final ValueChanged<dynamic> onSubmit;

  @override
  State<_TapCountTask> createState() => _TapCountTaskState();
}

class _TapCountTaskState extends State<_TapCountTask> {
  int taps = 0;

  @override
  Widget build(BuildContext context) {
    final target = widget.item.targetCount ?? 5;
    return Column(
      children: [
        Text(
          '$taps',
          style: GoogleFonts.fraunces(fontSize: 48, fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 12),
        Expanded(
          child: GridView.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
            ),
            itemCount: target,
            itemBuilder: (context, index) {
              final lit = index < taps;
              return GestureDetector(
                onTap: () {
                  if (taps < target) setState(() => taps++);
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  decoration: BoxDecoration(
                    color: lit ? NqColors.coral : NqColors.sand,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Icon(Icons.cookie_outlined, color: NqColors.ink),
                ),
              );
            },
          ),
        ),
        SizedBox(
          width: double.infinity,
          child: FilledButton(
            onPressed: () => widget.onSubmit(taps),
            child: const Text('OK'),
          ),
        ),
      ],
    );
  }
}

class _BarSplitTask extends StatefulWidget {
  const _BarSplitTask({required this.item, required this.onSubmit});
  final LessonItem item;
  final ValueChanged<dynamic> onSubmit;

  @override
  State<_BarSplitTask> createState() => _BarSplitTaskState();
}

class _BarSplitTaskState extends State<_BarSplitTask> {
  double parts = 2;
  String? fraction;

  String _partsHint(int targetParts) {
    return 'Split into $targetParts equal parts, then pick the unit fraction.';
  }

  @override
  Widget build(BuildContext context) {
    final p = parts.round().clamp(2, 6);
    final targetParts = widget.item.parts ?? 3;
    return Column(
      children: [
        Text(
          _partsHint(targetParts),
          style: GoogleFonts.nunitoSans(
            fontWeight: FontWeight.w700,
            color: NqColors.inkMuted,
          ),
        ),
        Text(
          'Parts: $p',
          style: GoogleFonts.fraunces(fontSize: 22, fontWeight: FontWeight.w700),
        ),
        Slider(
          value: parts,
          min: 2,
          max: 4,
          divisions: 2,
          label: '$p',
          activeColor: NqColors.teal,
          onChanged: (v) => setState(() => parts = v),
        ),
        SizedBox(
          height: 56,
          width: double.infinity,
          child: CustomPaint(
            painter: _EqualBarPainter(parts: p, shaded: 1),
          ),
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 8,
          children: widget.item.fractionChoices.map((f) {
            final selected = fraction == f;
            return ChoiceChip(
              label: Text(f),
              selected: selected,
              onSelected: (_) => setState(() => fraction = f),
            );
          }).toList(),
        ),
        const Spacer(),
        SizedBox(
          width: double.infinity,
          child: FilledButton(
            onPressed: fraction == null
                ? null
                : () => widget.onSubmit({'parts': p, 'fraction': fraction}),
            child: const Text('OK'),
          ),
        ),
      ],
    );
  }
}

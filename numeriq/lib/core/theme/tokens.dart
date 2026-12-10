import 'package:flutter/material.dart';

/// Brand tokens — deep teal + sand + ink; coral accent sparingly (PRD §7.2).
/// Brand shortlist (comments only): Aras / Sifir / Punca — working name remains NumeriQ.
class NqColors {
  static const teal = Color(0xFF0F6B6B);
  static const tealDark = Color(0xFF0A4F4F);
  static const sand = Color(0xFFE8DCC8);
  static const sandLight = Color(0xFFF3EDE2);
  static const ink = Color(0xFF1C2430);
  static const inkMuted = Color(0xFF4A5564);
  static const coral = Color(0xFFE07A5F);
  static const success = Color(0xFF2A9D8F);
  static const warn = Color(0xFFE9C46A);
  static const danger = Color(0xFFC1666B);
  static const surface = Color(0xFFF7F4EF);
  static const card = Color(0xFFFFFCF7);

  /// Color-blind-safe status (not red/green alone).
  static const statusStrong = Color(0xFF1B6CA8);
  static const statusProgress = Color(0xFFC9850C);
  static const statusSupport = Color(0xFF8B5E3C);
}

class NqBands {
  static const prasekolah = 'prasekolah';
  static const std1 = 'std1';
  static const std2 = 'std2';
  static const std3 = 'std3';

  static const ordered = [prasekolah, std1, std2, std3];

  static String label(String band, String locale) {
    const ms = {
      prasekolah: 'Prasekolah',
      std1: 'Tahun 1',
      std2: 'Tahun 2',
      std3: 'Tahun 3',
    };
    const en = {
      prasekolah: 'Preschool',
      std1: 'Standard 1',
      std2: 'Standard 2',
      std3: 'Standard 3',
    };
    return (locale == 'ms' ? ms : en)[band] ?? band;
  }
}

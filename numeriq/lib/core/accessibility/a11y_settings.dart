class A11ySettings {
  const A11ySettings({
    this.dyslexiaFont = false,
    this.ttsEnabled = false,
    this.reduceMotion = false,
    this.highContrast = false,
    this.slowPace = false,
    this.textScale = 1.0,
  });

  final bool dyslexiaFont;
  final bool ttsEnabled;
  final bool reduceMotion;
  final bool highContrast;
  final bool slowPace;
  final double textScale;

  A11ySettings copyWith({
    bool? dyslexiaFont,
    bool? ttsEnabled,
    bool? reduceMotion,
    bool? highContrast,
    bool? slowPace,
    double? textScale,
  }) {
    return A11ySettings(
      dyslexiaFont: dyslexiaFont ?? this.dyslexiaFont,
      ttsEnabled: ttsEnabled ?? this.ttsEnabled,
      reduceMotion: reduceMotion ?? this.reduceMotion,
      highContrast: highContrast ?? this.highContrast,
      slowPace: slowPace ?? this.slowPace,
      textScale: textScale ?? this.textScale,
    );
  }

  Map<String, dynamic> toJson() => {
        'dyslexiaFont': dyslexiaFont,
        'ttsEnabled': ttsEnabled,
        'reduceMotion': reduceMotion,
        'highContrast': highContrast,
        'slowPace': slowPace,
        'textScale': textScale,
      };

  factory A11ySettings.fromJson(Map<String, dynamic> json) {
    return A11ySettings(
      dyslexiaFont: json['dyslexiaFont'] as bool? ?? false,
      ttsEnabled: json['ttsEnabled'] as bool? ?? false,
      reduceMotion: json['reduceMotion'] as bool? ?? false,
      highContrast: json['highContrast'] as bool? ?? false,
      slowPace: json['slowPace'] as bool? ?? false,
      textScale: (json['textScale'] as num?)?.toDouble() ?? 1.0,
    );
  }
}

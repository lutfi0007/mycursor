class S {
  S(this.locale);
  final String locale;

  bool get isMs => locale == 'ms';

  String get appName => 'NumeriQ';
  // Brand shortlist (do not rename mid-MVP): Aras / Sifir / Punca

  String get tagline => isMs
      ? 'Kuasai konsep matematik, satu sesi singkat.'
      : 'Master math concepts, one short session at a time.';

  String get continueLearning => isMs ? 'Teruskan' : 'Continue';
  String get map => isMs ? 'Peta' : 'Map';
  String get practice => isMs ? 'Latihan' : 'Practice';
  String get parent => isMs ? 'Ibu bapa' : 'Parent';
  String get home => isMs ? 'Laman' : 'Home';
  String get profiles => isMs ? 'Profil' : 'Profiles';
  String get addProfile => isMs ? 'Tambah profil' : 'Add profile';
  String get language => isMs ? 'Bahasa' : 'Language';
  String get start => isMs ? 'Mula' : 'Start';
  String get next => isMs ? 'Seterusnya' : 'Next';
  String get check => isMs ? 'Semak' : 'Check';
  String get tryAgain => isMs ? 'Cuba lagi' : 'Try again';
  String get hint => isMs ? 'Petunjuk' : 'Hint';
  String get done => isMs ? 'Siap' : 'Done';
  String get levelUp => isMs ? 'Naik Aras' : 'Level Up';
  String get catchUp => isMs ? 'Kejar Semula' : 'Catch Up';
  String get challengeMe => isMs ? 'Cabar Saya' : 'Challenge Me';
  String get practiceMore => isMs ? 'Latih lagi' : 'Practice more';
  String get whatLearned => isMs ? 'Apa yang dipelajari' : 'What you learned';
  String get whatReview => isMs ? 'Apa untuk diulang' : 'What to review';
  String get offlineBanner => isMs
      ? 'Belajar offline aktif — sync bila ada rangkaian'
      : 'Offline learning on — sync when online';
  String get parentalConsent =>
      isMs ? 'Persetujuan ibu bapa (PDPA)' : 'Parental consent (PDPA)';
  String get consentBody => isMs
      ? 'Ibu bapa/penjaga ialah pemegang data untuk profil bawah 18. Kami guna data untuk pembelajaran & penambahbaikan produk sahaja — tiada jualan data.'
      : 'A parent/guardian is the data principal for under-18 profiles. We use data for learning and product improvement only — no selling personal data.';
  String get iAgree => isMs ? 'Saya setuju' : 'I agree';
  String get createChild => isMs ? 'Cipta profil anak' : 'Create child profile';
  String get childName => isMs ? 'Nama paparan' : 'Display name';
  String get chooseBand => isMs ? 'Pilih aras' : 'Choose level';
  String get accessibility => isMs ? 'Kebolehcapaian' : 'Accessibility';
  String get dyslexiaFont => isMs ? 'Fon mesra disleksia' : 'Dyslexia-friendly font';
  String get tts => isMs ? 'Bacaan suara (stub)' : 'Text-to-speech (stub)';
  String get reduceMotion => isMs ? 'Kurangkan gerakan' : 'Reduce motion';
  String get highContrast => isMs ? 'Kontras tinggi' : 'High contrast';
  String get slowPace => isMs ? 'Irama lebih perlahan' : 'Slower pace';
  String get parentGate => isMs
      ? 'Masukkan PIN ibu bapa (stub: 1234)'
      : 'Enter parent PIN (stub: 1234)';
  String get strengths => isMs ? 'Kuat' : 'Strengths';
  String get inProgress => isMs ? 'Dalam proses' : 'In progress';
  String get needsSupport => isMs ? 'Perlu sokongan' : 'Needs support';
  String get minutesThisWeek => isMs ? 'Minit minggu ini' : 'Minutes this week';
  String get sessions => isMs ? 'Sesi' : 'Sessions';
  String get recommendations => isMs ? 'Cadangan' : 'Recommendations';
  String get xp => 'XP';
  String get streak => isMs ? 'Rentetan' : 'Streak';
  String get wordsToKnow => isMs ? 'Perkataan penting' : 'Words to know';
  String get locked => isMs ? 'Terkunci' : 'Locked';
  String get mastered => isMs ? 'Dikuasai' : 'Mastered';
  String get available => isMs ? 'Sedia' : 'Available';
  String get syncNow => isMs ? 'Cuba sync' : 'Try sync';
  String get settings => isMs ? 'Tetapan' : 'Settings';
  String get switchProfile => isMs ? 'Tukar profil' : 'Switch profile';
  String get welcome => isMs ? 'Selamat datang' : 'Welcome';
  String get getStarted => isMs ? 'Mula sekarang' : 'Get started';
  String get correct => isMs ? 'Bagus!' : 'Correct!';
  String get notQuite => isMs ? 'Belum tepat' : 'Not quite';
  String get showModel => isMs ? 'Tunjuk model' : 'Show model';
}

import 'package:collection/collection.dart';

typedef LocaleMap = Map<String, String>;

String tr(LocaleMap map, String locale) {
  return map[locale] ?? map['en'] ?? map.values.firstOrNull ?? '';
}

class ContentPackManifest {
  ContentPackManifest({
    required this.packId,
    required this.subject,
    required this.version,
    required this.title,
    required this.bands,
  });

  final String packId;
  final String subject;
  final String version;
  final LocaleMap title;
  final List<String> bands;

  factory ContentPackManifest.fromJson(Map<String, dynamic> json) {
    return ContentPackManifest(
      packId: json['packId'] as String,
      subject: json['subject'] as String,
      version: json['version'] as String,
      title: Map<String, String>.from(json['title'] as Map),
      bands: (json['bands'] as List).cast<String>(),
    );
  }
}

class GlossaryEntry {
  GlossaryEntry({required this.ms, required this.en});
  final String ms;
  final String en;
}

class TopicNode {
  TopicNode({
    required this.id,
    required this.band,
    required this.strand,
    required this.title,
    required this.objective,
    required this.estimateMinutes,
    required this.prerequisites,
    required this.lessonAsset,
    required this.depth,
    this.glossary = const [],
    this.misconceptions = const [],
  });

  final String id;
  final String band;
  final String strand;
  final LocaleMap title;
  final LocaleMap objective;
  final int estimateMinutes;
  final List<String> prerequisites;
  final String lessonAsset;
  final String depth;
  final List<GlossaryEntry> glossary;
  final List<String> misconceptions;

  factory TopicNode.fromJson(Map<String, dynamic> json) {
    return TopicNode(
      id: json['id'] as String,
      band: json['band'] as String,
      strand: json['strand'] as String,
      title: Map<String, String>.from(json['title'] as Map),
      objective: Map<String, String>.from(json['objective'] as Map),
      estimateMinutes: json['estimateMinutes'] as int,
      prerequisites: (json['prerequisites'] as List? ?? const []).cast<String>(),
      lessonAsset: json['lessonAsset'] as String,
      depth: json['depth'] as String? ?? 'stub',
      glossary: (json['glossary'] as List? ?? const [])
          .map((e) => GlossaryEntry(
                ms: (e as Map)['ms'] as String,
                en: e['en'] as String,
              ))
          .toList(),
      misconceptions:
          (json['misconceptions'] as List? ?? const []).cast<String>(),
    );
  }
}

class LessonItem {
  LessonItem({
    required this.type,
    required this.id,
    this.prompt,
    this.choices = const [],
    this.correctId,
    this.correctIds = const [],
    this.hints = const [],
    this.misconceptionOnWrong,
    this.targetCount,
    this.parts,
    this.correctFraction,
    this.fractionChoices = const [],
  });

  final String type;
  final String id;
  final LocaleMap? prompt;
  final List<LessonChoice> choices;
  final String? correctId;
  final List<String> correctIds;
  final List<LocaleMap> hints;
  final String? misconceptionOnWrong;
  final int? targetCount;
  final int? parts;
  final String? correctFraction;
  final List<String> fractionChoices;

  factory LessonItem.fromJson(Map<String, dynamic> json) {
    return LessonItem(
      type: json['type'] as String,
      id: json['id'] as String,
      prompt: json['prompt'] == null
          ? null
          : Map<String, String>.from(json['prompt'] as Map),
      choices: (json['choices'] as List? ?? const [])
          .map((e) => LessonChoice.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
      correctId: json['correctId'] as String?,
      correctIds: (json['correctIds'] as List? ?? const []).cast<String>(),
      hints: (json['hints'] as List? ?? const [])
          .map((e) => Map<String, String>.from(e as Map))
          .toList(),
      misconceptionOnWrong: json['misconceptionOnWrong'] as String?,
      targetCount: json['targetCount'] as int?,
      parts: json['parts'] as int?,
      correctFraction: json['correctFraction'] as String?,
      fractionChoices:
          (json['fractionChoices'] as List? ?? const []).cast<String>(),
    );
  }

  bool isCorrect(dynamic answer) {
    switch (type) {
      case 'mcq':
      case 'explain_choice':
        return answer == correctId;
      case 'multi_select':
        final selected = (answer as List).cast<String>()..sort();
        final expected = [...correctIds]..sort();
        return const ListEquality<String>().equals(selected, expected);
      case 'tap_count':
        return answer == targetCount;
      case 'bar_split':
        if (answer is Map) {
          return answer['parts'] == parts &&
              answer['fraction'] == correctFraction;
        }
        return false;
      default:
        return false;
    }
  }
}

class LessonChoice {
  LessonChoice({
    required this.id,
    required this.label,
    this.equal,
  });

  final String id;
  final LocaleMap label;
  final bool? equal;

  factory LessonChoice.fromJson(Map<String, dynamic> json) {
    return LessonChoice(
      id: json['id'] as String,
      label: Map<String, String>.from(json['label'] as Map),
      equal: json['equal'] as bool?,
    );
  }
}

class LessonBlock {
  LessonBlock({
    required this.id,
    required this.type,
    required this.title,
    this.body,
    this.prompt,
    this.item,
    this.items = const [],
    this.ttsKey,
    this.renderer,
  });

  final String id;
  final String type;
  final LocaleMap title;
  final LocaleMap? body;
  final LocaleMap? prompt;
  final LessonItem? item;
  final List<LessonItem> items;
  final String? ttsKey;
  final String? renderer;

  factory LessonBlock.fromJson(Map<String, dynamic> json) {
    return LessonBlock(
      id: json['id'] as String,
      type: json['type'] as String,
      title: Map<String, String>.from(json['title'] as Map),
      body: json['body'] == null
          ? null
          : Map<String, String>.from(json['body'] as Map),
      prompt: json['prompt'] == null
          ? null
          : Map<String, String>.from(json['prompt'] as Map),
      item: json['item'] == null
          ? null
          : LessonItem.fromJson(Map<String, dynamic>.from(json['item'] as Map)),
      items: (json['items'] as List? ?? const [])
          .map((e) => LessonItem.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
      ttsKey: json['ttsKey'] as String?,
      renderer: json['renderer'] as String?,
    );
  }
}

class Lesson {
  Lesson({
    required this.nodeId,
    required this.depth,
    required this.analogy,
    required this.blocks,
    required this.wrapTips,
  });

  final String nodeId;
  final String depth;
  final LocaleMap analogy;
  final List<LessonBlock> blocks;
  final Map<String, LocaleMap> wrapTips;

  factory Lesson.fromJson(Map<String, dynamic> json) {
    final wrap = json['wrapTips'] as Map<String, dynamic>? ?? {};
    return Lesson(
      nodeId: json['nodeId'] as String,
      depth: json['depth'] as String? ?? 'stub',
      analogy: Map<String, String>.from(json['analogy'] as Map),
      blocks: (json['blocks'] as List)
          .map((e) => LessonBlock.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
      wrapTips: wrap.map(
        (k, v) => MapEntry(k, Map<String, String>.from(v as Map)),
      ),
    );
  }
}

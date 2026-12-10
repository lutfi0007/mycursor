import 'dart:convert';

import 'package:flutter/services.dart';

import 'models.dart';

class ContentRepository {
  ContentRepository();

  ContentPackManifest? _manifest;
  List<TopicNode> _nodes = const [];
  final Map<String, Lesson> _lessons = {};

  ContentPackManifest get manifest {
    final m = _manifest;
    if (m == null) {
      throw StateError('Content not loaded');
    }
    return m;
  }

  List<TopicNode> get nodes => _nodes;

  TopicNode? nodeById(String id) =>
      _nodes.cast<TopicNode?>().firstWhere((n) => n!.id == id, orElse: () => null);

  List<TopicNode> nodesForBand(String band) =>
      _nodes.where((n) => n.band == band).toList();

  Future<void> load() async {
    final manifestRaw =
        await rootBundle.loadString('assets/content/math_pack_v1/manifest.json');
    _manifest = ContentPackManifest.fromJson(
      jsonDecode(manifestRaw) as Map<String, dynamic>,
    );

    final mapRaw =
        await rootBundle.loadString('assets/content/math_pack_v1/topic_map.json');
    final mapJson = jsonDecode(mapRaw) as Map<String, dynamic>;
    _nodes = (mapJson['nodes'] as List)
        .map((e) => TopicNode.fromJson(Map<String, dynamic>.from(e as Map)))
        .toList();
  }

  Future<Lesson> loadLesson(TopicNode node) async {
    final cached = _lessons[node.id];
    if (cached != null) return cached;
    final path = 'assets/content/math_pack_v1/${node.lessonAsset}';
    final raw = await rootBundle.loadString(path);
    final lesson = Lesson.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    _lessons[node.id] = lesson;
    return lesson;
  }
}

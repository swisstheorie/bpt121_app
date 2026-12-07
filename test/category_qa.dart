import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:bpt121_app/models/question.dart';
import 'package:bpt121_app/services/question_service.dart';

void check(bool condition, String label) {
  if (!condition) throw StateError(label);
}

void main(List<String> args) {
  check(args.length == 1, 'Supply the approved question bank snapshot');
  final snapshot = jsonDecode(File(args.single).readAsStringSync()) as Map;
  const counts = {
    'arv2_lenkzeit': 65,
    'arv2_arbeitszeit': 81,
    'arv2_pausen': 42,
    'arv2_ruhezeit': 85,
    'arv2_dokumentation': 90,
    'arv2_geltungsbereich': 137,
  };
  const quotas = {
    'arv2_lenkzeit': 4,
    'arv2_arbeitszeit': 5,
    'arv2_pausen': 2,
    'arv2_ruhezeit': 5,
    'arv2_dokumentation': 6,
    'arv2_geltungsbereich': 8,
  };
  const aliases = {
    'arv2_lenkzeiten': 'arv2_lenkzeit',
    'arv2_arbeitszeiten': 'arv2_arbeitszeit',
    'arv2_ruhezeiten': 'arv2_ruhezeit',
    'arv2_fahrtschreiber': 'arv2_dokumentation',
  };
  final topics = QuestionService.getTopics();
  check(topics.length == 6, 'Topic count');
  check(topics.map((t) => t.id).toSet().containsAll(counts.keys), 'Topic IDs');
  final expectedDe = snapshot['de'] as List;
  int checked = 0;
  int simulationRuns = 0;
  for (final language in ['de', 'fr', 'it']) {
    final expected = snapshot[language] as List;
    final bank = QuestionService.getFreeQuestions(language);
    check(bank.length == 500 && expected.length == 500, '$language bank size');
    void verify(Question question, String entryPoint) {
      final row = expected[question.id - 1] as Map;
      final base = expectedDe[question.id - 1] as Map;
      check(question.id == row['id'], '$language $entryPoint ID');
      check(
          question.topicId == row['topicId'] &&
              question.topicId == base['topicId'],
          '$language $entryPoint topic #${question.id}');
      check(question.text == row['text'],
          '$language $entryPoint text #${question.id}');
      check(jsonEncode(question.options) == jsonEncode(row['options']),
          '$language $entryPoint options #${question.id}');
      check(question.explanation == row['explanation'],
          '$language $entryPoint explanation #${question.id}');
      check(question.correctIndex == row['correctIndex'],
          '$language $entryPoint answer #${question.id}');
      check(
          question.category == row['category'] &&
              question.isVerified == row['isVerified'],
          '$language metadata #${question.id}');
    }

    final allIds = <int>{};
    final freeIds = <int>{};
    for (final topic in topics) {
      final id = topic.id;
      final premium = QuestionService.getAccessibleQuestionsByTopic(id,
          language: language, isPremium: true);
      final normal =
          QuestionService.getQuestionsByTopic(id, language: language);
      final free = QuestionService.getAccessibleQuestionsByTopic(id,
          language: language, isPremium: false);
      final ref = expected.where((q) => q['topicId'] == id).toList();
      check(premium.length == counts[id] && normal.length == premium.length,
          '$language $id count');
      check(topic.getTitle(language).trim().isNotEmpty, '$language $id title');
      check(free.length == ref.where((q) => (q['id'] as int) <= 30).length,
          '$language $id free count');
      for (var i = 0; i < premium.length; i++) {
        final q = premium[i];
        check(
            q.id == ref[i]['id'] && identical(q, normal[i]) && allIds.add(q.id),
            '$language $id unique IDs and order');
        verify(q, 'premium topic');
        checked++;
      }
      for (final q in free) {
        check(q.id <= 30 && freeIds.add(q.id), '$language free IDs');
        verify(q, 'free topic');
      }
    }
    check(allIds.length == 500 && freeIds.length == 30,
        '$language access totals');
    for (final e in aliases.entries) {
      final a = QuestionService.getQuestionsByTopic(e.key, language: language);
      final b =
          QuestionService.getQuestionsByTopic(e.value, language: language);
      check(
          a.length == b.length &&
              Iterable<int>.generate(a.length)
                  .every((i) => identical(a[i], b[i])),
          '$language alias ${e.key}');
    }
    final preview = QuestionService.generateSimulationExam(
        language: language, isPremium: false);
    check(preview.length == 30, '$language preview simulation size');
    for (int i = 0; i < preview.length; i++) {
      check(preview[i].id == i + 1, '$language preview IDs');
      verify(preview[i], 'preview simulation');
    }
    for (int seed = 0; seed < 100; seed++) {
      final exam = QuestionService.generateSimulationExam(
          language: language, random: Random(seed));
      check(exam.length == 30 && exam.map((q) => q.id).toSet().length == 30,
          '$language simulation size and uniqueness');
      for (final e in quotas.entries) {
        check(exam.where((q) => q.topicId == e.key).length == e.value,
            '$language simulation quota ${e.key}');
      }
      for (final q in exam) {
        verify(q, 'premium simulation');
      }
      simulationRuns++;
    }
    stdout.writeln(
        '$language: 6 topics, 500 unique IDs, 30 free IDs, localized fields PASS');
  }
  stdout.writeln(
      '$checked/1500 topic versions and $simulationRuns/300 premium simulations PASS');
}

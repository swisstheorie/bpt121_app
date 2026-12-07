import 'dart:convert';
import 'dart:io';
import 'package:bpt121_app/models/question.dart';
import 'package:bpt121_app/models/questions_fr.dart';
import 'package:bpt121_app/models/questions_it.dart';

void require(bool ok, String label) {
  if (!ok) throw StateError(label);
}

void main(List<String> args) {
  require(args.length == 1, 'Supply the expected bank snapshot JSON path');
  final expected = jsonDecode(File(args.first).readAsStringSync()) as Map;
  const banks = {
    'de': sampleGermanBpt121Questions,
    'fr': sampleFrenchBpt121Questions,
    'it': sampleItalianBpt121Questions,
  };
  require(expected.length == 3, 'Language count');
  for (final entry in banks.entries) {
    final lang = entry.key;
    final bank = entry.value;
    final want = expected[lang] as List;
    require(bank.length == 500 && want.length == 500, '$lang: bank length');
    for (var i = 0; i < bank.length; i++) {
      final q = bank[i];
      final ref = want[i] as Map;
      final name = '$lang Q${i + 1}';
      final actual = <String, Object>{
        'id': q.id,
        'category': q.category,
        'text': q.text,
        'options': q.options,
        'correctIndex': q.correctIndex,
        'explanation': q.explanation,
        'topicId': q.topicId,
        'isVerified': q.isVerified,
      };
      require(q.id == i + 1, '$name: ID or order');
      require(q.options.length == 3 && q.options.toSet().length == 3,
          '$name: option count or duplicate');
      require(q.correctIndex >= 0 && q.correctIndex < 3, '$name: answer key');
      for (final field in actual.entries) {
        require(jsonEncode(field.value) == jsonEncode(ref[field.key]),
            '$name: ${field.key} differs from approved snapshot');
      }
    }
    stdout.writeln('$lang: 500 matching Dart Question instances');
  }
  stdout.writeln('PASS: 1,500 question instances; all fields, option order and answers');
}

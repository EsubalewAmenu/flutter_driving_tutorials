import 'dart:io';
import 'dart:math';

import 'package:flutter/services.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

class LegacyDatabase {
  static Database? _database;

  static Future<Database> get database async {
    if (_database != null) return _database!;
    final documents = await getApplicationDocumentsDirectory();
    final target = p.join(documents.path, 'driving_content_v1.db');
    if (!await File(target).exists()) {
      final data = await rootBundle.load('assets/data/full.hrm');
      await File(target).writeAsBytes(
        data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes),
        flush: true,
      );
    }
    _database = await openDatabase(target, readOnly: true);
    return _database!;
  }

  static Future<List<Question>> questions(int count) async {
    final db = await database;
    final rows = await db.query(
      'que',
      columns: ['id', 'question', 'a', 'b', 'c', 'd'],
      orderBy: 'RANDOM()',
      limit: count,
    );
    return rows.map(Question.fromRow).toList();
  }

  static Future<List<TrafficSign>> signs(String type) async {
    final db = await database;
    final rows = await db.query(
      'sign',
      columns: ['image', 'description'],
      where: 'type = ?',
      whereArgs: [type],
      orderBy: 'id',
    );
    return rows.map(TrafficSign.fromRow).toList();
  }
}

class Question {
  Question({required this.text, required this.answers, required this.correct});
  final String text;
  final List<String> answers;
  final int correct;

  factory Question.fromRow(Map<String, Object?> row) {
    final raw = ['a', 'b', 'c', 'd']
        .map((key) => (row[key] as String? ?? '').trim())
        .where((answer) => answer.isNotEmpty)
        .toList();
    var correct = raw.indexWhere((answer) => answer.startsWith('***'));
    if (correct < 0) correct = 0;
    final clean = raw
        .map((answer) => answer.replaceFirst('***', '').trim())
        .toList();
    final order = List.generate(clean.length, (index) => index)
      ..shuffle(Random());
    return Question(
      text: row['question'] as String? ?? '',
      answers: order.map((index) => clean[index]).toList(),
      correct: order.indexOf(correct),
    );
  }
}

class TrafficSign {
  const TrafficSign(this.image, this.description);
  final String image;
  final String description;

  factory TrafficSign.fromRow(Map<String, Object?> row) => TrafficSign(
    row['image'] as String? ?? '',
    row['description'] as String? ?? '',
  );
}

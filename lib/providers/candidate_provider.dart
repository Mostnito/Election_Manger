// lib/providers/transaction_provider.dart
import 'package:flutter/foundation.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../models/candidate.dart';

class CandidateProvider with ChangeNotifier {
  static const String _dbName = 'election.db';
  static const String _tableName = 'election_db';
  Database? _database;
  List<Candidate> _candidates = [];

  List<Candidate> get candidates => _candidates;

  CandidateProvider() {
    fetchAndSetCandidate(); // โหลดข้อมูลเมื่อ Provider ถูกสร้าง
  }

  // กระบวนการที่ 2: การสร้างฐานข้อมูล
  Future<void> _initDatabase() async {
    if (_database != null) return;
    try {
      final dbPath = await getDatabasesPath();
      final path = join(dbPath, _dbName);
      _database = await openDatabase(
        path,
        version: 1,
        onCreate: (db, version) {
          print('กำลังสร้างฐานข้อมูล $_tableName...');
          return db.execute(
            'CREATE TABLE $_tableName(id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT,party TEXT,district TEXT, votes integer, status TEXT)',
          );
        },
      );
      print('ฐานข้อมูลเริ่มต้นที่ $path');
    } catch (e) {
      print('Error : $e');
    }
  }

  // กระบวนการที่ 3: การ Insert
  Future<void> addCandidate(
    String name,
    String party,
    String district,
    int votes,
    String status,
  ) async {
    await _initDatabase(); // ตรวจสอบว่า DB พร้อมใช้งาน
    if (_database == null) return;

    final newCandidate = Candidate(
      name: name,
      party: party,
      district: district,
      votes: votes,
      status: status,
    );

    final id = await _database!.insert(
      _tableName,
      newCandidate.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
    print('เพิ่มลงฐานข้อมูลแล้ว : $id');
    await fetchAndSetCandidate(); // โหลดข้อมูลใหม่หลัง insert
  }

  // กระบวนการที่ 4: การ Read
  Future<void> fetchAndSetCandidate() async {
    await _initDatabase();
    if (_database == null) return;

    final dataList = await _database!.query(_tableName);
    _candidates = dataList
        .map((item) => Candidate.fromMap(item))
        .toList();
    print('Fetched ${_candidates.length} transactions.');
    notifyListeners(); // แจ้ง UI ให้วาดใหม่
  }

  // กระบวนการที่ 5: การ Update
  Future<void> updateCandidate(int id, Candidate newTransaction) async {
    if (_database == null) return;
    await _database!.update(
      _tableName,
      newTransaction.toMap(),
      where: 'id = ?',
      whereArgs: [id],
    );
    await fetchAndSetCandidate();
    print('update success ${id}');
  }

  // กระบวนการที่ 6: การ Delete
  Future<void> deleteCandidate(int id) async {
    if (_database == null) return;
    await _database!.delete(_tableName, where: 'id = ?', whereArgs: [id]);
    await fetchAndSetCandidate();
  }

   Future<List<Map<String, dynamic>>> sumCandidate() async {
    await _initDatabase();
    if (_database == null) return [];
    final result = await _database!.rawQuery('''
      SELECT party, SUM(votes) AS total_votes
      FROM $_tableName
      GROUP BY party
      ORDER BY total_votes DESC
    ''');

    print('Success Sum');
    return result;
  }



  
}
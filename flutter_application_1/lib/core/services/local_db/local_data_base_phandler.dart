
import 'dart:typed_data';

import 'package:flutter_application_1/view/auth_section/register_section/model/user_model.dart';
import 'package:get/get.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class LocalDataBaseHandler extends GetxController {

  Future<Database> initDataBase() async {
    final databasesPath = await getDatabasesPath();
    final path = join(databasesPath, 'TestApp.db');

    return await openDatabase(
      path,
      version: 2,
      onCreate: (Database db, int version) async {
        await db.execute('''
          CREATE TABLE Users (
            id INTEGER PRIMARY KEY,
            username TEXT NOT NULL,
            email TEXT NOT NULL,
            commercial_name TEXT NOT NULL,
            commercial_account TEXT NOT NULL,
            store_license BLOB NOT NULL,
            sync_status TEXT NOT NULL
          )
        ''');
      },
    );
  }

  // Add or save user
  Future<int> addUser({
    required Database db,
    required UserModel user,
  }) async {
    return await db.insert(
      'Users',
      user.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // Get users
  Future<List<UserModel>> getUsers({
    required Database db,
  }) async {
    final data = await db.query('Users');

    return data.map((item) => UserModel.fromMap(item)).toList();
  }

  // Update user
  Future<int> updateUser({
    required Database db,
    required UserModel user,
  }) async {
    if (user.id == null) {
      throw Exception('User id is required');
    }

    return await db.update(
      'Users',
      user.toMap(),
      where: 'id = ?',
      whereArgs: [user.id],
    );
  }

  // Delete user
  Future<int> deleteUser({
    required Database db,
    required int id,
  }) async {
    return await db.delete(
      'Users',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Save registration image
  Future<int> saveImage({
    required Database db,
    required Uint8List image,
  }) async {
    return await db.update(
      'Users',
      {'store_license': image},
      where: 'id = ?',
      whereArgs: [1],
    );
  }
}

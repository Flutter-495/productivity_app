import 'package:sqflite/sqflite.dart';

import 'package:productivity_app/core/schema/interfaces/create_table.dart';

class Timeline implements CreateTable {
  
  @override
  Future<void> createTable(Database database) async {
    await database.execute(
      '''
        create table if not exists Timeline(
          id integer primary key autoincrement,
          name text not null,
          description text,
          startDate integer,
          deadline integer,
          timestamp integer not null
        );
      '''
    );
  }

}

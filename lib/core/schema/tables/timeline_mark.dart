import 'package:sqflite/sqflite.dart';

import 'package:productivity_app/core/schema/interfaces/create_table.dart';

class TimelineMark implements CreateTable {

  @override
  Future<void> createTable(Database database) async {
    await database.execute(
      '''
        create table if not exists TimelineMark(
          id integer primary key autoincrement,
          timelineId integer not null,
          name text not null,
          description text,
          timestamp integer not null,
          foreign key (timelineId) references Timeline(id)
            on update cascade
            on delete cascade
        );
      '''
    );
  }

}
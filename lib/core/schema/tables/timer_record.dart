import 'package:sqflite/sqflite.dart';

import 'package:productivity_app/core/schema/interfaces/create_table.dart';

class TimerRecord implements CreateTable {

  @override
  Future<void> createTable(Database database) async {
    await database.execute(
      '''
        create table if not exists TimerRecord (
          id integer primary key autoincrement,
          timerId integer not null,
          timelineId integer not null,
          timelineMarkId integer,
          startDate integer not null,
          duration integer,
          foreign key (timerId) references Timer(id)
            on update cascade
            on delete cascade,
          foreign key (timelineId) references Timeline(id)
            on update cascade
            on delete cascade,
          foreign key (timelineMarkId) references TimelineMark(id)
            on update cascade
            on delete cascade
        );
      '''
    );
  }
  
}

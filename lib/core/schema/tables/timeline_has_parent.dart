import 'package:sqflite/sqflite.dart';

import 'package:productivity_app/core/schema/interfaces/create_table.dart';

class TimelineHasParent implements CreateTable {

  @override
  Future<void> createTable(Database database) async {
    await database.execute(
      '''
        create table if not exists TimelineHasParent(
          timelineId integer not null unique,
          parentTimelineId integer not null,
          parentTimelineMarkId integer,
          foreign key (timelineId) references Timeline(id)
            on update cascade
            on delete cascade,
          foreign key (parentTimelineId) references Timeline(id)
            on update cascade
            on delete cascade,
          foreign key (parentTimelineMarkId) references TimelineMark(id)
            on update cascade
            on delete cascade
        );
      '''
    );
  }

}

import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sqflite/sqflite.dart';
import 'package:test_app/Modules/todo_app/Archive/archive_tasks.dart';
import 'package:test_app/Modules/todo_app/Tasks/new_task.dart';
import 'package:test_app/Modules/todo_app/doneTasks/done_tasks.dart';
import 'package:test_app/shared/cubit/states.dart';

class AppCubit extends Cubit<AppStates> {
  AppCubit() : super(AppIntialState());

  static AppCubit get(context) => BlocProvider.of(context);

  int currentIndex = 0;

  List<Widget> screens = [NewTaskScreen(), DoneTasks(), ArchiveTasks()];
  List<String> titles = ['Tasks', 'Done Tasks', 'Archive Tasks'];

  void changeIndex(int index) {
    currentIndex = index;
    emit(AppChangeBottomNavBarState());
  }

  Database? database;
  List newtasks = [];
  List donetasks = [];
  List archivetasks = [];

  Future<void> createDatabase() async {
    try {
      database = await openDatabase(
        'todo.db',
        version: 1,
        onCreate: (db, version) {
          print('database created');
          db.execute(
            'create table tasks (id integer primary key autoincrement, title text, date text, time text, status text)',
          );
        },
        onOpen: (db) {
          print('database opened');
          
        },
      );
      getFromDatabase(database);
      print('Database initialized successfully');
      emit(AppCreateDatabaseState());
    } catch (error) {
      print('Error opening database: ${error.toString()}');
    }
  }

  Future<void> insertToDatabase({
    required String title,
    required String date,
    required String time,
  }) async {
    if (database == null) {
      print('Database is not initialized');
      return;
    }

    try {
      int id = await database!.transaction((txn) async {
        return await txn.rawInsert(
          'INSERT INTO tasks(title, date, time, status) VALUES(?, ?, ?, ?)',
          [title, date, time, 'new'],
        );
      });

      print('$id inserted successfully');
      emit(AppInsertDatabaseState());

      // Now fetch updated data
      getFromDatabase(database);
      emit(AppGetDatabaseState());
    } catch (error) {
      print('Error inserting data: ${error.toString()}');
    }
  }

  void updateDatabase({required String status, required int id}) async {
    if (database == null) {
      print('Database is not initialized');
      return;
    }

    await database!.rawUpdate('UPDATE tasks SET status = ? WHERE id = ?', [
      status,
      id,
    ]);
    print('Task $id updated to status $status');

    getFromDatabase(database);
    emit(AppUpdateDatabaseState());

    // Fetch updated data
  }

  void getFromDatabase(database) {
    if (database == null) {
      print('Database is null');
    }
    try {
      newtasks = [];
      donetasks = [];
      archivetasks = [];
      database!.rawQuery('SELECT * FROM tasks').then((value) {
        value.forEach((element) {
          if (element['status'] == 'new') {
            newtasks.add(element);
          } else if (element['status'] == 'done') {
            donetasks.add(element);
          } else {
            archivetasks.add(element);
          }
        });
        print('Data fetched successfully: ${value.length} tasks');
        emit(AppGetDatabaseState());
      });
    } catch (error) {
      print('Error getting data: $error');
    }
  }

  void deleteFromDatabase({required int id}) async {
    if (database == null) {
      print('Database is not initialized');
      return;
    }

    try {
      await database!.rawDelete('DELETE FROM tasks WHERE id = ?', [id]);
      print('Task $id deleted successfully');
      getFromDatabase(database);
      emit(AppDeleteDatabaseState());
    } catch (error) {
      print('Error deleting task: ${error.toString()}');
    }
  }

  bool isBottomSheetShown = false;
  IconData fabIcon = Icons.edit;

  bool isDark = false;

  void changeBottomSheetState({required bool isShow, required IconData icon}) {
    isBottomSheetShown = isShow;
    fabIcon = icon;
    emit(AppChangeBottomSheetState());
  }

  void changeAppTheme({bool? fromCache}) {
    if (fromCache != null) {
      isDark = fromCache;
    } else {
      isDark = !isDark;
    }
    emit(AppChangeThemeState());
  }
}

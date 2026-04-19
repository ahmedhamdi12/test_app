import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sqflite/sqflite.dart';
import 'package:test_app/Modules/todo_app/Archive/archive_tasks.dart';
import 'package:test_app/Modules/todo_app/Tasks/new_task.dart';
import 'package:test_app/Modules/todo_app/doneTasks/done_tasks.dart';
import 'package:test_app/shared/components/components.dart';
import 'package:test_app/shared/components/constants.dart';
import 'package:test_app/shared/cubit/cubit.dart';
import 'package:test_app/shared/cubit/states.dart';

class HomeLayout extends StatelessWidget {
  HomeLayout({super.key});

  var titleController = TextEditingController();
  var timeController = TextEditingController();
  var dateController = TextEditingController();
  var scaffoldKey = GlobalKey<ScaffoldState>();
  var formKey = GlobalKey<FormState>();

  Widget build(BuildContext context) {
    return BlocConsumer<AppCubit, AppStates>(
      listener: (context, state) {
        if (state is AppInsertDatabaseState) {
          Navigator.pop(context);
        }
      },
      builder: (BuildContext context, state) {
        AppCubit cubit = AppCubit.get(context);
        return Scaffold(
          key: scaffoldKey,
          appBar: AppBar(title: Text(cubit.titles[cubit.currentIndex])),
          body: cubit.screens[cubit.currentIndex],
          floatingActionButton: FloatingActionButton(
            child: Icon(cubit.fabIcon),
            onPressed: () {
              if (cubit.isBottomSheetShown) {
                if (formKey.currentState != null &&
                    formKey.currentState!.validate()) {
                  cubit.insertToDatabase(
                    title: titleController.text,
                    date: dateController.text,
                    time: timeController.text,
                  );

                  titleController.clear();
                  timeController.clear();
                  dateController.clear();
                }
              } else {
                // setState(() {
                //   fabIcon = Icons.add;
                //   isBottomSheetShown = true;
                // });
                scaffoldKey.currentState!
                    .showBottomSheet(
                      elevation: 20.0,
                      (context) => Container(
                        padding: EdgeInsets.all(20.0),
                        color: Colors.white,

                        child: Form(
                          key: formKey,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              defaultFormField(
                                controller: titleController,
                                keyboardType: TextInputType.text,
                                validator: (value) {
                                  if (value!.isEmpty) {
                                    return 'Title is required';
                                  }
                                  return null;
                                },
                                label: 'Task Title',
                              ),
                              SizedBox(height: 10.0),
                              defaultFormField(
                                controller: timeController,
                                keyboardType: TextInputType.datetime,
                                validator: (value) {
                                  if (value!.isEmpty) {
                                    return 'Time is required';
                                  }
                                  return null;
                                },
                                label: 'Task Time',
                                prefixIcon: Icons.watch_later_outlined,
                                onTap: () {
                                  showTimePicker(
                                    context: context,
                                    initialTime: TimeOfDay.now(),
                                  ).then((value) {
                                    if (value != null) {
                                      timeController.text = value!
                                          .format(context)
                                          .toString();
                                    }
                                  });
                                },
                              ),
                              SizedBox(height: 10.0),
                              defaultFormField(
                                controller: dateController,
                                keyboardType: TextInputType.datetime,
                                validator: (value) {
                                  if (value!.isEmpty) {
                                    return 'Date is required';
                                  }
                                  return null;
                                },
                                label: 'Task Date',
                                prefixIcon: Icons.calendar_month_outlined,
                                onTap: () {
                                  FocusScope.of(
                                    context,
                                  ).requestFocus(FocusNode());
                                  showDatePicker(
                                    context: context,
                                    initialDate: DateTime.now(),
                                    firstDate: DateTime.now(),
                                    lastDate: DateTime(2030, 12, 31),
                                  ).then((value) {
                                    if (value != null) {
                                      dateController.text = value
                                          .toString()
                                          .split(' ')[0];
                                    }
                                  });
                                },
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                    .closed
                    .then((value) {
                      cubit.changeBottomSheetState(
                        isShow: false,
                        icon: Icons.edit,
                      );
                    });
                cubit.changeBottomSheetState(isShow: true, icon: Icons.add);
              }
            },
          ),
          bottomNavigationBar: BottomNavigationBar(
            type: BottomNavigationBarType.fixed,
            currentIndex: cubit.currentIndex,
            onTap: (index) {
              cubit.changeIndex(index);
            },
            items: [
              BottomNavigationBarItem(
                icon: Icon(Icons.task_alt_outlined),
                label: 'Tasks',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.done_all_outlined),
                label: 'Done Tasks',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.archive_outlined),
                label: 'Archive Tasks',
              ),
            ],
          ),
        );
      },
    );
  }
}

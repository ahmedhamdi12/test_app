import 'package:bloc/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_app/Modules/basics_app/Counter/cubit/states.dart';

class CounterCubit extends Cubit<CounterStates> {
  CounterCubit() : super(counterIntialState());
  int counter = 1;

  static CounterCubit get(context) => BlocProvider.of(context);

  void plus() {
    counter++;
    emit(counterPlusState());
  }
  void minus() {
    counter--;
    emit(counterMinusState());
  }
}

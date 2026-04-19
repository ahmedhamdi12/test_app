import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_app/Modules/news_app/Business/business_screen.dart';
import 'package:test_app/Modules/news_app/Scinece/science_screen.dart';
import 'package:test_app/Modules/shop_app/Setting/setting_screen.dart';
import 'package:test_app/Modules/news_app/Sports/sports_screen.dart';
import 'package:test_app/layout/NewsLayout/Cubit/states.dart';
import 'package:test_app/shared/network/remote/dio_helper.dart';

class NewsCubit extends Cubit<NewsStates> {
  NewsCubit() : super(NewsInitial());

  static NewsCubit get(context) => BlocProvider.of(context);

  int currentIndex = 0;

  List<BottomNavigationBarItem> bottomItems = [
    BottomNavigationBarItem(icon: Icon(Icons.business), label: 'Business'),
    BottomNavigationBarItem(icon: Icon(Icons.sports), label: 'Sports'),
    BottomNavigationBarItem(icon: Icon(Icons.science), label: 'Science'),
    BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Settings'),
  ];

  List<Widget> screens = [
    BusinessScreen(),
    SportsScreen(),
    ScienceScreen(),
    SettingScreen(),
  ];

  void changeBottomNavBar(int index) {
    currentIndex = index;
    emit(NewsBottomNavState());
  }

  List<dynamic> business = [];
  List<dynamic> sports = [];
  List<dynamic> science = [];

  void getBusiness() {
    DioHelper.getData(
          url: 'v2/everything',
          query: {
            'q': 'business+Egypt',

            'apiKey': '65f7f556ec76449fa7dc7c0069f040ca',
          },
        )
        .then((value) {
          business = value.data['articles'];
          emit(NewsGetBusinessSuccessState());
        })
        .catchError((error) {
          emit(NewsGetBusinessErrorState(error.toString()));
        });
  }

  void getSports() {
    DioHelper.getData(
          url: 'v2/everything',
          query: {
            'q': 'sports+Egypt',

            'apiKey': '65f7f556ec76449fa7dc7c0069f040ca',
          },
        )
        .then((value) {
          sports = value.data['articles'];
          emit(NewsGetSportsSuccessState());
        })
        .catchError((error) {
          emit(NewsGetSportsErrorState(error.toString()));
        });
  }

  void getScience() {
    DioHelper.getData(
          url: 'v2/everything',
          query: {
            'q': 'science+Egypt',

            'apiKey': '65f7f556ec76449fa7dc7c0069f040ca',
          },
        )
        .then((value) {
          science = value.data['articles'];
          emit(NewsGetScienceSuccessState());
        })
        .catchError((error) {
          emit(NewsGetScienceErrorState(error.toString()));
        });
  }

  List<dynamic> search = [];
  void getSearch(String value) {
    DioHelper.getData(
          url: 'v2/everything',
          query: {'q': '$value', 'apiKey': '65f7f556ec76449fa7dc7c0069f040ca'},
        )
        .then((value) {
          search = value.data['articles'];
          emit(NewsGetSearchSuccessState());
        })
        .catchError((error) {
          emit(NewsGetSearchErrorState(error.toString()));
        });
  }
}

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_app/Modules/social_app/Chats/chat_screen.dart';
import 'package:test_app/Modules/social_app/Home/home_screen.dart';
import 'package:test_app/Modules/social_app/Profile/profile_screen.dart';
import 'package:test_app/Modules/social_app/Search/search_screen.dart';
import 'package:test_app/layout/SocialLayout/Cubit/states.dart';

class SocialLayoutCubit extends Cubit<SocialLayoutStates> {
  SocialLayoutCubit() : super(SocialLayoutInitialState());

  static SocialLayoutCubit get(context) => BlocProvider.of(context);

  int currentindex = 0;

  List<Widget> screens = [
    HomeScreen(),
    ChatScreen(),
    SearchScreen(),
    ProfileScreen(),
  ];

  List<BottomNavigationBarItem> bottomItems = [
    BottomNavigationBarItem(icon: Icon(CupertinoIcons.home), label: ''),
    BottomNavigationBarItem(icon: Icon(CupertinoIcons.chat_bubble), label: ''),
    BottomNavigationBarItem(icon: Icon(CupertinoIcons.search), label: ''),
    BottomNavigationBarItem(
      icon: Icon(CupertinoIcons.profile_circled),
      label: '',
    ),
  ];

  void changebottomnav(index) {
    currentindex = index;
    emit(SocialBottomNavChangeState());
  }
}

import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_app/Modules/basics_app/Counter/counter_screen.dart';
import 'package:test_app/Modules/shop_app/Login/shop_login_screen.dart';
import 'package:test_app/Modules/shop_app/on_boarding/on_boarding_screen.dart';
import 'package:test_app/Modules/social_app/Login/social_login_screen.dart';
import 'package:test_app/layout/NewsLayout/Cubit/cubit.dart';
import 'package:test_app/layout/NewsLayout/news_layout.dart';
import 'package:test_app/layout/ShopLayout/Cubit/cubit.dart';
import 'package:test_app/layout/ShopLayout/shop_layout.dart';
import 'package:test_app/layout/SocialLayout/Cubit/cubit.dart';
import 'package:test_app/layout/SocialLayout/social_layout.dart';
import 'package:test_app/layout/TodoLayout/todo_layout.dart';
import 'package:test_app/shared/bloc_observer.dart';
import 'package:test_app/shared/network/local/cache_helper.dart';
import 'package:test_app/shared/network/remote/dio_helper.dart';
import 'package:test_app/shared/styles/themes.dart';
import 'package:test_app/shared/cubit/cubit.dart';
import 'package:test_app/shared/cubit/states.dart';

// Background message handler for Firebase Messaging
// @pragma('vm:entry-point')
// Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
//   print('Handling a background message: ${message.messageId}');
// }

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  Bloc.observer = MyBlocObserver();
  DioHelper.init();
  await Firebase.initializeApp();
  await CacheHelper.init();

  Widget widget;

  // CacheHelper.getData can return null, so use nullable types
  bool? onBoarding = CacheHelper.getData(key: 'onBoarding');
  //String? token = CacheHelper.getData(key: 'token');
  String? uId = CacheHelper.getData(key: 'uId');

  // if (onBoarding != null) {
  //   if (token != null) {
  //     widget = ShopLayout();
  //   } else {
  //     widget = ShopLoginScreen();
  //   }
  // } else {
  //   widget = OnBoardingScreen();
  // }

  if (onBoarding != null) {
    if (uId != null) {
      widget = SocialLayout();
    } else {
      widget = SocialLoginScreen();
    }
  } else {
    widget = OnBoardingScreen();
  }

  // Initialize Firebase
  // try {
  //   await Firebase.initializeApp();
  //   print('Firebase initialized successfully');

  //   // Set the background message handler
  //   FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  //   print('Background message handler registered');
  // } catch (e) {
  //   print('Error initializing Firebase: $e');
  // }

  runApp(MyApp(startWidget: widget));
}

class MyApp extends StatelessWidget {
  final Widget? startWidget;
  MyApp({this.startWidget});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (BuildContext context) => NewsCubit()
            ..getBusiness()
            ..getSports()
            ..getScience(),
        ),
        BlocProvider(
          create: (BuildContext context) => AppCubit()..createDatabase(),
        ),
        BlocProvider(
          create: (BuildContext context) => ShopCubit()
            ..getHomeData()
            ..getCategories()
            ..getUserData(),
        ),
        BlocProvider(create: (BuildContext context) => SocialLayoutCubit()),
      ],
      child: BlocConsumer<AppCubit, AppStates>(
        listener: (context, state) {},
        builder: (context, state) {
          var appCubit = AppCubit.get(context);
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: lightTheme,
            darkTheme: darkTheme,
            themeMode: appCubit.isDark ? ThemeMode.dark : ThemeMode.light,
            home: startWidget,
          );
        },
      ),
    );
  }
}

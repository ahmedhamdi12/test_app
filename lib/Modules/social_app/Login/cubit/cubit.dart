import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_app/Models/shopmodels/loginmodel/login_model.dart';
import 'package:test_app/Modules/shop_app/Login/cubit/states.dart';
import 'package:test_app/Modules/social_app/Login/cubit/states.dart';
import 'package:test_app/shared/network/end_point.dart';
import 'package:test_app/shared/network/remote/dio_helper.dart';

class SocialLoginCubit extends Cubit<SocialLoginStates> {
  SocialLoginCubit() : super(SocialLoginInitialState());

  static SocialLoginCubit get(context) => BlocProvider.of(context);

  //LoginResponse? loginModel;

  void userLogin({required String email, required String password}) {
    FirebaseAuth.instance
        .signInWithEmailAndPassword(email: email, password: password)
        .then((onValue) {
          print(onValue.user?.email);
          print(onValue.user?.uid);
          emit(SocialLoginSuccessState(onValue.user!.uid));
        })
        .catchError((error) {
          emit(SocialLoginErrorState(error.toString()));
        });
  }

  IconData suffix = Icons.visibility_outlined;
  bool ispassword = true;

  void changePasswordVisibility() {
    ispassword = !ispassword;
    suffix = ispassword
        ? Icons.visibility_outlined
        : Icons.visibility_off_outlined;

    emit(SocialChangeVisibility());
  }
}

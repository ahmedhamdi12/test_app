import 'dart:ffi';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_app/Models/Socialapp/social_user_model.dart';
import 'package:test_app/Models/shopmodels/loginmodel/login_model.dart';
import 'package:test_app/Modules/shop_app/Register/cubit/states.dart';
import 'package:test_app/Modules/social_app/Register/cubit/states.dart';
import 'package:test_app/shared/network/end_point.dart';
import 'package:test_app/shared/network/remote/dio_helper.dart';

class SocialRegisterCubit extends Cubit<SocialRegisterStates> {
  SocialRegisterCubit() : super(SocialRegisterInitialState());

  static SocialRegisterCubit get(context) => BlocProvider.of(context);

  void userRegister({
    required String username,
    required String email,
    required String password,
  }) {
    emit(SocialRegisterLoadingState());
    FirebaseAuth.instance
        .createUserWithEmailAndPassword(email: email, password: password)
        .then((onValue) {
          print(onValue.user?.email);
          print(onValue.user?.uid);

          userCreate(
            username: username,
            email: email,
            password: password,
            uId: onValue.user!.uid,
          );
        })
        .catchError((error) {
          print(error.toString());
          emit(SocialRegisterErrorState(error.toString()));
        });
  }

  void userCreate({
    required String username,
    required String email,
    required String password,
    required String uId,
  }) {
    SocialUserModel model = SocialUserModel(
      email: email,
      name: username,
      password: password,
      uId: uId,
      isEmailVerified: false,
    );
    FirebaseFirestore.instance
        .collection('users')
        .doc(uId)
        .set(model.toMap())
        .then((onValue) {
          emit(SocialCreateSuccessState());
        })
        .catchError((error) {
          print(error.toString());
          emit(SocialCreateErrorState(error.toString()));
        });
  }

  IconData suffix = Icons.visibility_outlined;
  bool ispassword = true;

  void changePasswordVisibility() {
    ispassword = !ispassword;
    suffix = ispassword
        ? Icons.visibility_outlined
        : Icons.visibility_off_outlined;

    emit(SocialRegisterChangeVisibility());
  }
}

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_app/Models/shopmodels/loginmodel/login_model.dart';
import 'package:test_app/Modules/shop_app/Register/cubit/states.dart';
import 'package:test_app/shared/network/end_point.dart';
import 'package:test_app/shared/network/remote/dio_helper.dart';

class ShopRegisterCubit extends Cubit<ShopRegisterStates> {
  ShopRegisterCubit() : super(ShopRegisterInitialState());

  static ShopRegisterCubit get(context) => BlocProvider.of(context);

  void userRegister({
    required String username,
    required String email,
    required String password,
  }) {
    emit(ShopRegisterLoadingState());
    DioHelper.postData(
          url: REGISTER,
          data: {
            'username': username,
            'email': email,
            'password': password,
            'role': 'USER',
          },
        )
        .then((value) {
          print("REGISTER RESPONSE DATA: ${value.data}");
          final registerModel = LoginResponse.fromJson(value.data);
          emit(ShopRegisterSuccessState(registerModel: registerModel));
        })
        .catchError((error, stackTrace) {
          String errorMessage = error.toString();
          if (error is DioException) {
            if (error.response?.data != null && error.response?.data is Map) {
              errorMessage = error.response?.data['message'] ?? errorMessage;
            }
            print("STATUS CODE: ${error.response?.statusCode}");
            print("RESPONSE DATA: ${error.response?.data}");
          } else {
            print("NON-DIO ERROR: $error");
            print("STACKTRACE: $stackTrace");
          }
          emit(ShopRegisterErrorState(errorMessage));
        });
  }

  IconData suffix = Icons.visibility_outlined;
  bool ispassword = true;

  void changePasswordVisibility() {
    ispassword = !ispassword;
    suffix = ispassword
        ? Icons.visibility_outlined
        : Icons.visibility_off_outlined;

    emit(ShopRegisterChangeVisibility());
  }
}

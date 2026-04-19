import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_app/Models/shopmodels/loginmodel/login_model.dart';
import 'package:test_app/Modules/shop_app/Login/cubit/states.dart';
import 'package:test_app/shared/network/end_point.dart';
import 'package:test_app/shared/network/remote/dio_helper.dart';

class ShopLoginCubit extends Cubit<ShopLoginStates> {
  ShopLoginCubit() : super(ShopLoginInitialState());

  static ShopLoginCubit get(context) => BlocProvider.of(context);

  //LoginResponse? loginModel;

  void userLogin({required String username, required String password}) {
    DioHelper.postData(
          url: LOGIN,
          data: {'username': username, 'password': password},
        )
        .then((value) {
          print(value.data);
          final loginModel = LoginResponse.fromJson(value.data);
          print('LOGIN user: ${loginModel.data?.user?.username}, email: ${loginModel.data?.user?.email}');
          print(loginModel.message);
          print(loginModel.statusCode);
          print(loginModel.success);
          emit(ShopLoginSuccessState(loginModel: loginModel));
        })
        .catchError((error) {
          String errorMessage = error.toString();
          if (error is DioException) {
            if (error.response?.data != null && error.response?.data is Map) {
              errorMessage = error.response?.data['message'] ?? errorMessage;
            }
            print("STATUS CODE: ${error.response?.statusCode}");
            print("RESPONSE DATA: ${error.response?.data}");
            print("FULL URL: ${error.requestOptions.uri}");
          }
          emit(ShopLoginErrorState(errorMessage));
        });
  }

  IconData suffix = Icons.visibility_outlined;
  bool ispassword = true;

  void changePasswordVisibility() {
    ispassword = !ispassword;
    suffix = ispassword
        ? Icons.visibility_outlined
        : Icons.visibility_off_outlined;

    emit(ShopChangeVisibility());
  }
}

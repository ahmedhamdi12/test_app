import 'package:test_app/Models/shopmodels/loginmodel/login_model.dart';

abstract class ShopLoginStates {}

class ShopLoginInitialState extends ShopLoginStates {}

class ShopLoginSuccessState extends ShopLoginStates {
  final LoginResponse loginModel;

  ShopLoginSuccessState({required this.loginModel});
}

class ShopLoginErrorState extends ShopLoginStates {
  final String error;

  ShopLoginErrorState(this.error);
}

class ShopChangeVisibility extends ShopLoginStates {}

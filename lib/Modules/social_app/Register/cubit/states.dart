import 'package:test_app/Models/shopmodels/loginmodel/login_model.dart';

abstract class SocialRegisterStates {}

class SocialRegisterInitialState extends SocialRegisterStates {}

class SocialRegisterLoadingState extends SocialRegisterStates {}

class SocialRegisterSuccessState extends SocialRegisterStates {
  
}

class SocialRegisterErrorState extends SocialRegisterStates {
  final String error;

  SocialRegisterErrorState(this.error);
}

class SocialCreateSuccessState extends SocialRegisterStates {
  
}

class SocialCreateErrorState extends SocialRegisterStates {
  final String error;

  SocialCreateErrorState(this.error);
}

class SocialRegisterChangeVisibility extends SocialRegisterStates {}

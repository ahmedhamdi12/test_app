abstract class ShopStates {}

class ShopInitialStates extends ShopStates {}

class BottomNavChangeState extends ShopStates {}

class ShopSuccessProductState extends ShopStates {}

class ShopErrorProductState extends ShopStates {
  final String error;

  ShopErrorProductState({required this.error});
}

class ShopSuccessCategoryState extends ShopStates {}

class ShopErrorCategoryState extends ShopStates {
  final String error;

  ShopErrorCategoryState({required this.error});
}

class ShopLoadingProfileState extends ShopStates {}

class ShopSuccessProfileState extends ShopStates {}

class ShopErrorProfileState extends ShopStates {
  final String error;

  ShopErrorProfileState({required this.error});
}

class ShopUpdateProfileLoadingState extends ShopStates {}

class ShopUpdateProfileSuccessState extends ShopStates {}

class ShopUpdateProfileErrorState extends ShopStates {
  final String error;

  ShopUpdateProfileErrorState({required this.error});
}

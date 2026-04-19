import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_app/Models/shopmodels/CategoryModel/category_model.dart';
import 'package:test_app/Models/shopmodels/ProductModel/product_model.dart';
import 'package:test_app/Modules/shop_app/Categories/catigories_screen.dart';
import 'package:test_app/Modules/shop_app/Favirouts/faviorites_screen.dart';
import 'package:test_app/Modules/shop_app/Setting/setting_screen.dart';
import 'package:test_app/Modules/shop_app/products/proudct_screen.dart';
import 'package:test_app/layout/ShopLayout/Cubit/states.dart';
import 'package:test_app/shared/network/end_point.dart';
import 'package:test_app/shared/network/remote/dio_helper.dart';
import 'package:test_app/shared/network/local/cache_helper.dart';
import 'package:test_app/Models/shopmodels/loginmodel/login_model.dart';

class ShopCubit extends Cubit<ShopStates> {
  ShopCubit() : super(ShopInitialStates());

  static ShopCubit get(context) => BlocProvider.of(context);

  int currentIndex = 0;

  List<Widget> screnns = [
    ProudctScreen(),
    CatigoriesScreen(),
    FavioritesScreen(),
    SettingScreen(),
  ];

  List<BottomNavigationBarItem> bottomitems = [
    BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
    BottomNavigationBarItem(icon: Icon(Icons.grid_3x3), label: 'Catigouries'),
    BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'favorites'),
    BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Settings'),
  ];

  void BottomNavChange(int index) {
    currentIndex = index;

    emit(BottomNavChangeState());
  }

  ProductsResponse? productmodel;

  void getHomeData() {
    DioHelper.getData(url: PRODUCTS)
        .then((value) {
          productmodel = ProductsResponse.fromJson(value.data);
          emit(ShopSuccessProductState());
        })
        .catchError((error) {
          print(error.toString());
          emit(ShopErrorProductState(error: error.toString()));
        });
  }

  CategoryResponse? categorymodel;

  void getCategories() {
    DioHelper.getData(url: CATEGORIES)
        .then((value) {
          print('api response : ${value.data}');
          categorymodel = CategoryResponse.fromJson(value.data);
          print('categories : ${categorymodel?.data?.categories.length}');
          emit(ShopSuccessCategoryState());
        })
        .catchError((error) {
          print(error.toString());
          emit(ShopErrorCategoryState(error: error.toString()));
        });
  }

  User? userModel;

  void setUserFromLogin(User user) {
    userModel = user;
    print(
      'SET USER: username=${user.username}, email=${user.email}, avatar=${user.avatar?.url}',
    );
    emit(ShopSuccessProfileState());
  }

  void getUserData() {
    emit(ShopLoadingProfileState());
    String? token = CacheHelper.getData(key: 'token');
    print('TOKEN USED: $token');
    DioHelper.getData(url: PROFILE, token: token)
        .then((value) {
          print('GET_USER_DATA SUCCESS: ${value.data}');
          userModel = User.fromJson(value.data['data']);
          emit(ShopSuccessProfileState());
        })
        .catchError((error) {
          print('GET_USER_DATA ERROR: ${error.toString()}');
          if (error is DioException) {
            print('GET_USER_DATA RESPONSE: ${error.response?.data}');
          }
          emit(ShopErrorProfileState(error: error.toString()));
        });
  }

  void updateUserData({required String username, required String email}) {
    emit(ShopUpdateProfileLoadingState());
    String? token = CacheHelper.getData(key: 'token');
    DioHelper.patchData(
          url: PROFILE,
          data: {'username': username, 'email': email},
          token: token,
        )
        .then((value) {
          userModel = User.fromJson(value.data['data']);
          emit(ShopUpdateProfileSuccessState());
        })
        .catchError((error) {
          print(error.toString());
          emit(ShopUpdateProfileErrorState(error: error.toString()));
        });
  }
}

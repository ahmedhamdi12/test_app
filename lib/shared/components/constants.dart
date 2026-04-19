import 'package:test_app/Modules/shop_app/Login/shop_login_screen.dart';
import 'package:test_app/shared/components/components.dart';
import 'package:test_app/shared/network/local/cache_helper.dart';

void signOut(context) {
  CacheHelper.removeData(key: 'token').then((value) {
            navigatetonotreturn(context, ShopLoginScreen());
          });
}
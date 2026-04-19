import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:test_app/Models/shopmodels/loginmodel/login_model.dart';
import 'package:test_app/Modules/shop_app/Login/cubit/cubit.dart';
import 'package:test_app/Modules/shop_app/Login/cubit/states.dart';
import 'package:test_app/Modules/shop_app/Register/shop_register_screen.dart';
import 'package:test_app/layout/ShopLayout/Cubit/cubit.dart';
import 'package:test_app/layout/ShopLayout/shop_layout.dart';
import 'package:test_app/shared/components/components.dart';
import 'package:test_app/shared/network/local/cache_helper.dart';

class ShopLoginScreen extends StatelessWidget {
  ShopLoginScreen({super.key});
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool obscurePassword = false;
  final formkey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => ShopLoginCubit(),
      child: BlocConsumer<ShopLoginCubit, ShopLoginStates>(
        listener: (context, state) {
          if (state is ShopLoginSuccessState) {
            if (state.loginModel.statusCode == 200 &&
                state.loginModel.success == true) {
              // Success - show green toast
              // Fluttertoast.showToast(
              //   msg: state.loginModel.message,
              //   toastLength: Toast.LENGTH_SHORT,
              //   gravity: ToastGravity.BOTTOM,
              //   timeInSecForIosWeb: 1,
              //   backgroundColor: Colors.green,
              //   textColor: Colors.white,
              //   fontSize: 16.0,
              // );

              print(state.loginModel.message);
              print(state.loginModel.data!.accessToken);

              CacheHelper.saveData(
                key: 'token',
                value: state.loginModel.data!.accessToken,
              ).then((value) {
                // Store user data from login model directly — no extra API call needed!
                ShopCubit.get(context).setUserFromLogin(state.loginModel.data!.user!);
                navigatetonotreturn(context, ShopLayout());
              });
            } else {
              // Error response with 404 status
              Fluttertoast.showToast(
                msg: state.loginModel.message,
                toastLength: Toast.LENGTH_SHORT,
                gravity: ToastGravity.BOTTOM,
                timeInSecForIosWeb: 1,
                backgroundColor: Colors.red,
                textColor: Colors.white,
                fontSize: 16.0,
              );
              print(state.loginModel.message);
            }
          } else if (state is ShopLoginErrorState) {
            // Exception/error handling
            final errorMessage = state.error.contains('404')
                ? 'User does not exist'
                : state.error;
            Fluttertoast.showToast(
              msg: errorMessage,
              toastLength: Toast.LENGTH_SHORT,
              gravity: ToastGravity.BOTTOM,
              timeInSecForIosWeb: 1,
              backgroundColor: Colors.red,
              textColor: Colors.white,
              fontSize: 16.0,
            );
            // ScaffoldMessenger.of(context).showSnackBar(
            //   SnackBar(
            //     content: Text(errorMessage),
            //     backgroundColor: Colors.red,
            //   ),
            // );
            print('Error: $errorMessage');
          }
        },
        builder: (context, state) {
          return Scaffold(
            appBar: AppBar(),
            body: Center(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(30.0),
                  child: Form(
                    key: formkey,
                    child: Column(
                      children: [
                        Text(
                          'lOGIN',
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                        Text(
                          'Login now to our app',
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),

                        SizedBox(height: 20),

                        defaultFormField(
                          controller: emailController,
                          keyboardType: TextInputType.emailAddress,
                          validator: (value) =>
                              value!.isEmpty ? "Email must be not empty" : null,
                          label: 'Email Address',
                          prefixIcon: Icons.email_outlined,
                        ),
                        SizedBox(height: 10),

                        defaultFormField(
                          controller: passwordController,
                          keyboardType: TextInputType.visiblePassword,
                          validator: (value) => value!.isEmpty
                              ? "Password must be not empty"
                              : null,
                          label: 'Password',
                          prefixIcon: Icons.lock_outline,
                          suffix: ShopLoginCubit.get(context).suffix,
                          obscureText: ShopLoginCubit.get(context).ispassword,
                          suffixPressed: () {
                            ShopLoginCubit.get(
                              context,
                            ).changePasswordVisibility();
                          },
                        ),
                        SizedBox(height: 16),

                        defaultButton(
                          function: () {
                            if (formkey.currentState!.validate()) {
                              ShopLoginCubit.get(context).userLogin(
                                username: emailController.text,
                                password: passwordController.text,
                              );
                            }
                          },
                          text: 'LOGIN',
                          radius: 20.0,
                        ),
                        Row(
                          children: [
                            Text('Don\'t have any account?'),
                            Spacer(),
                            TextButton(
                              onPressed: () {
                                navigateto(context, ShopRegisterScreen());
                              },
                              child: Text('Register Now'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

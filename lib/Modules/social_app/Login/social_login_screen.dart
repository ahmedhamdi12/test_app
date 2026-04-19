import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:test_app/Modules/shop_app/Login/cubit/cubit.dart';
import 'package:test_app/Modules/shop_app/Register/shop_register_screen.dart';
import 'package:test_app/Modules/social_app/Login/cubit/cubit.dart';
import 'package:test_app/Modules/social_app/Login/cubit/states.dart';
import 'package:test_app/Modules/social_app/Register/social_register_screen.dart';
import 'package:test_app/layout/SocialLayout/social_layout.dart';
import 'package:test_app/shared/components/components.dart';
import 'package:test_app/shared/network/local/cache_helper.dart';

class SocialLoginScreen extends StatelessWidget {
  SocialLoginScreen({super.key});
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool obscurePassword = false;
  final formkey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => SocialLoginCubit(),
      child: BlocConsumer<SocialLoginCubit, SocialLoginStates>(
        listener: (context, state) {
          if (state is SocialLoginErrorState) {
            Fluttertoast.showToast(
              msg: state.error,
              toastLength: Toast.LENGTH_SHORT,
              gravity: ToastGravity.BOTTOM,
              timeInSecForIosWeb: 1,
              backgroundColor: Colors.red,
              textColor: Colors.white,
              fontSize: 16.0,
            );
          }

          if (state is SocialLoginSuccessState) {
            CacheHelper.saveData(key: 'uId', value: state.uId).then((onValue) {
              navigatetonotreturn(context, SocialLayout());
            });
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
                          'Login now to Communicate with friends',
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
                          suffix: SocialLoginCubit.get(context).suffix,
                          obscureText: SocialLoginCubit.get(context).ispassword,
                          suffixPressed: () {
                            SocialLoginCubit.get(
                              context,
                            ).changePasswordVisibility();
                          },
                        ),
                        SizedBox(height: 16),

                        defaultButton(
                          function: () {
                            if (formkey.currentState!.validate()) {
                              SocialLoginCubit.get(context).userLogin(
                                email: emailController.text,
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
                                navigateto(context, SocialRegisterScreen());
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

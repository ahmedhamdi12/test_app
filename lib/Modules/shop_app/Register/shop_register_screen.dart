import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:test_app/Modules/shop_app/Register/cubit/cubit.dart';
import 'package:test_app/Modules/shop_app/Register/cubit/states.dart';
import 'package:test_app/Modules/shop_app/Login/shop_login_screen.dart';
import 'package:test_app/shared/components/components.dart';
import 'package:test_app/shared/network/local/cache_helper.dart';

class ShopRegisterScreen extends StatelessWidget {
  ShopRegisterScreen({super.key});

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => ShopRegisterCubit(),
      child: BlocConsumer<ShopRegisterCubit, ShopRegisterStates>(
        listener: (context, state) {
          if (state is ShopRegisterSuccessState) {
            if (state.registerModel.statusCode == 200 ||
                state.registerModel.statusCode == 201) {
              CacheHelper.saveData(
                key: 'token',
                value: state.registerModel.data?.accessToken,
              ).then((value) {
                navigatetonotreturn(context, ShopLoginScreen());
              });
            } else {
              Fluttertoast.showToast(
                msg: state.registerModel.message,
                toastLength: Toast.LENGTH_SHORT,
                gravity: ToastGravity.BOTTOM,
                backgroundColor: Colors.red,
                textColor: Colors.white,
                fontSize: 16.0,
              );
            }
          } else if (state is ShopRegisterErrorState) {
            Fluttertoast.showToast(
              msg: state.error,
              toastLength: Toast.LENGTH_SHORT,
              gravity: ToastGravity.BOTTOM,
              backgroundColor: Colors.red,
              textColor: Colors.white,
              fontSize: 16.0,
            );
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
                    key: formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'REGISTER',
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                        Text(
                          'Register now to our app',
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                        const SizedBox(height: 20),
                        defaultFormField(
                          controller: nameController,
                          keyboardType: TextInputType.name,
                          validator: (value) =>
                              value!.isEmpty ? "Name must not be empty" : null,
                          label: 'User Name',
                          prefixIcon: Icons.person,
                        ),
                        const SizedBox(height: 10),
                        defaultFormField(
                          controller: emailController,
                          keyboardType: TextInputType.emailAddress,
                          validator: (value) =>
                              value!.isEmpty ? "Email must not be empty" : null,
                          label: 'Email Address',
                          prefixIcon: Icons.email_outlined,
                        ),
                        const SizedBox(height: 10),
                        defaultFormField(
                          controller: passwordController,
                          keyboardType: TextInputType.visiblePassword,
                          validator: (value) => value!.isEmpty
                              ? "Password must not be empty"
                              : null,
                          label: 'Password',
                          prefixIcon: Icons.lock_outline,
                          suffix: ShopRegisterCubit.get(context).suffix,
                          obscureText: ShopRegisterCubit.get(
                            context,
                          ).ispassword,
                          suffixPressed: () {
                            ShopRegisterCubit.get(
                              context,
                            ).changePasswordVisibility();
                          },
                        ),
                        const SizedBox(height: 16),
                        state is ShopRegisterLoadingState
                            ? const Center(child: CircularProgressIndicator())
                            : defaultButton(
                                function: () {
                                  if (formKey.currentState!.validate()) {
                                    ShopRegisterCubit.get(context).userRegister(
                                      username: nameController.text,
                                      email: emailController.text,
                                      password: passwordController.text,
                                    );
                                  }
                                },
                                text: 'REGISTER',
                                radius: 20.0,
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

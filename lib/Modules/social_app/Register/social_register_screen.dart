import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:test_app/Modules/shop_app/Register/cubit/cubit.dart';
import 'package:test_app/Modules/shop_app/Register/cubit/states.dart';
import 'package:test_app/Modules/shop_app/Login/shop_login_screen.dart';
import 'package:test_app/Modules/social_app/Login/social_login_screen.dart';
import 'package:test_app/Modules/social_app/Register/cubit/cubit.dart';
import 'package:test_app/Modules/social_app/Register/cubit/states.dart';
import 'package:test_app/layout/SocialLayout/social_layout.dart';
import 'package:test_app/shared/components/components.dart';
import 'package:test_app/shared/network/local/cache_helper.dart';

class SocialRegisterScreen extends StatelessWidget {
  SocialRegisterScreen({super.key});

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => SocialRegisterCubit(),
      child: BlocConsumer<SocialRegisterCubit, SocialRegisterStates>(
        listener: (context, state) {
          if (state is SocialCreateSuccessState) {
            navigatetonotreturn(context, SocialLayout());

          }
          // if (state is SocialRegisterSuccessState) {
          //   if (state.registerModel.statusCode == 200 ||
          //       state.registerModel.statusCode == 201) {
          //     CacheHelper.saveData(
          //       key: 'token',
          //       value: state.registerModel.data?.accessToken,
          //     ).then((value) {
          //       navigatetonotreturn(context, SocialLoginScreen());
          //     });
          //   } else {
          //     Fluttertoast.showToast(
          //       msg: state.registerModel.message,
          //       toastLength: Toast.LENGTH_SHORT,
          //       gravity: ToastGravity.BOTTOM,
          //       backgroundColor: Colors.red,
          //       textColor: Colors.white,
          //       fontSize: 16.0,
          //     );
          //   }
          // } else if (state is SocialRegisterErrorState) {
          //   Fluttertoast.showToast(
          //     msg: state.error,
          //     toastLength: Toast.LENGTH_SHORT,
          //     gravity: ToastGravity.BOTTOM,
          //     backgroundColor: Colors.red,
          //     textColor: Colors.white,
          //     fontSize: 16.0,
          //   );
          // }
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
                          'Register now to  Communicate with friends',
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
                          suffix: SocialRegisterCubit.get(context).suffix,
                          obscureText: SocialRegisterCubit.get(
                            context,
                          ).ispassword,
                          suffixPressed: () {
                            SocialRegisterCubit.get(
                              context,
                            ).changePasswordVisibility();
                          },
                        ),
                        const SizedBox(height: 16),
                        state is SocialRegisterLoadingState
                            ? const Center(child: CircularProgressIndicator())
                            : defaultButton(
                                function: () {
                                  if (formKey.currentState!.validate()) {
                                    SocialRegisterCubit.get(
                                      context,
                                    ).userRegister(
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

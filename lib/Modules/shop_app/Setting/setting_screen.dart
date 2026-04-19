import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_app/layout/ShopLayout/Cubit/cubit.dart';
import 'package:test_app/layout/ShopLayout/Cubit/states.dart';
import 'package:test_app/shared/components/components.dart';
import 'package:test_app/shared/cubit/cubit.dart';
import 'package:test_app/shared/cubit/states.dart';
import 'package:test_app/shared/network/local/cache_helper.dart';
import 'package:test_app/Modules/shop_app/Login/shop_login_screen.dart';

class SettingScreen extends StatelessWidget {
  SettingScreen({super.key});

  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ShopCubit, ShopStates>(
      listener: (context, state) {
        if (state is ShopUpdateProfileSuccessState) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Profile updated successfully!'),
              backgroundColor: Colors.green,
            ),
          );
        }
      },
      builder: (context, state) {
        var shopCubit = ShopCubit.get(context);
        var userModel = shopCubit.userModel;

        if (userModel != null) {
          nameController.text = userModel.username ?? '';
          emailController.text = userModel.email ?? '';
        }

        return BlocBuilder<AppCubit, AppStates>(
          builder: (context, appState) {
            var appCubit = AppCubit.get(context);
            return Scaffold(
              body: userModel == null
                  ? const Center(child: CircularProgressIndicator())
                  : Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Form(
                        key: formKey,
                        child: ListView(
                          children: [
                            // ── Profile Header Row ───────────────────
                            Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: Theme.of(context)
                                    .colorScheme
                                    .surfaceContainerHighest
                                    .withOpacity(0.4),
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Row(
                                children: [
                                  // Avatar
                                  CircleAvatar(
                                    radius: 36,
                                    backgroundColor: Theme.of(
                                      context,
                                    ).colorScheme.primary.withOpacity(0.15),
                                    backgroundImage:
                                        (userModel.avatar?.url != null &&
                                            userModel.avatar!.url!.isNotEmpty)
                                        ? NetworkImage(userModel.avatar!.url!)
                                        : null,
                                    child:
                                        (userModel.avatar?.url == null ||
                                            userModel.avatar!.url!.isEmpty)
                                        ? Text(
                                            (userModel.username ?? 'U')
                                                .substring(0, 1)
                                                .toUpperCase(),
                                            style: TextStyle(
                                              fontSize: 26,
                                              fontWeight: FontWeight.bold,
                                              color: Theme.of(
                                                context,
                                              ).colorScheme.primary,
                                            ),
                                          )
                                        : null,
                                  ),
                                  const SizedBox(width: 16),
                                  // Name + Email
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          userModel.username ?? '',
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleMedium
                                              ?.copyWith(
                                                fontWeight: FontWeight.bold,
                                              ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          userModel.email ?? '',
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodyMedium
                                              ?.copyWith(color: Colors.grey),
                                        ),
                                      ],
                                    ),
                                  ),
                                  // Edit pencil icon
                                  IconButton(
                                    icon: const Icon(Icons.edit_outlined),
                                    tooltip: 'Edit Profile',
                                    onPressed: () {
                                      _showEditDialog(
                                        context,
                                        shopCubit,
                                        userModel.username ?? '',
                                        userModel.email ?? '',
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 28),

                            // ── Update Profile loading indicator ─────
                            if (state is ShopUpdateProfileLoadingState)
                              const LinearProgressIndicator(),
                            const SizedBox(height: 10),

                            // ── Dark Mode toggle ─────────────────────
                            SwitchListTile(
                              title: const Text('Dark Mode'),
                              secondary: const Icon(Icons.dark_mode_outlined),
                              value: appCubit.isDark,
                              onChanged: (value) {
                                appCubit.changeAppTheme();
                              },
                            ),
                            const SizedBox(height: 10),

                            // ── Logout ───────────────────────────────
                            defaultButton(
                              function: () {
                                CacheHelper.removeData(key: 'token').then((
                                  value,
                                ) {
                                  if (value) {
                                    shopCubit.userModel = null;
                                    navigatetonotreturn(
                                      context,
                                      ShopLoginScreen(),
                                    );
                                  }
                                });
                              },
                              text: 'LOGOUT',
                            ),
                          ],
                        ),
                      ),
                    ),
            );
          },
        );
      },
    );
  }

  void _showEditDialog(
    BuildContext context,
    ShopCubit cubit,
    String currentName,
    String currentEmail,
  ) {
    final editNameController = TextEditingController(text: currentName);
    final editEmailController = TextEditingController(text: currentEmail);
    final editFormKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Edit Profile'),
        content: Form(
          key: editFormKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: editNameController,
                decoration: const InputDecoration(
                  labelText: 'Username',
                  prefixIcon: Icon(Icons.person_outline),
                  border: OutlineInputBorder(),
                ),
                validator: (v) => v!.isEmpty ? 'Name must not be empty' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: editEmailController,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  prefixIcon: Icon(Icons.email_outlined),
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.emailAddress,
                validator: (v) => v!.isEmpty ? 'Email must not be empty' : null,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (editFormKey.currentState!.validate()) {
                Navigator.pop(ctx);
                cubit.updateUserData(
                  username: editNameController.text,
                  email: editEmailController.text,
                );
              }
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }
}

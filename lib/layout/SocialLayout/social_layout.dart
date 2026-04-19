import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_app/layout/SocialLayout/Cubit/cubit.dart';
import 'package:test_app/layout/SocialLayout/Cubit/states.dart';

class SocialLayout extends StatelessWidget {
  const SocialLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SocialLayoutCubit, SocialLayoutStates>(
      listener: (context, state) {},
      builder: (context, state) {
        var cubit = SocialLayoutCubit.get(context);
        return Scaffold(
          appBar: AppBar(
            leading: IconButton(
              onPressed: () {},
              icon: Icon(CupertinoIcons.heart),
            ),
            title: Center(
              child: Text('Hamdoly', style: TextStyle(fontSize: 30)),
            ),
            actions: [
              IconButton(onPressed: () {}, icon: Icon(CupertinoIcons.plus)),
            ],
          ),

          body: cubit.screens[cubit.currentindex],
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: cubit.currentindex,
            items: cubit.bottomItems,
            onTap: (index) {
              cubit.changebottomnav(index);
            },
          ),
        );
      },
    );
  }
}

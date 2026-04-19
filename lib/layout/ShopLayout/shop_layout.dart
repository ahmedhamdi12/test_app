import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_app/Modules/shop_app/Search/search_screen.dart';

import 'package:test_app/layout/ShopLayout/Cubit/cubit.dart';
import 'package:test_app/layout/ShopLayout/Cubit/states.dart';
import 'package:test_app/shared/components/components.dart';
import 'package:test_app/shared/network/local/cache_helper.dart';

class ShopLayout extends StatelessWidget {
  const ShopLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ShopCubit, ShopStates>(
      listener: (context, state) {},
      builder: (context, state) {
        var cubit = ShopCubit.get(context);
        return Scaffold(
          appBar: AppBar(
            title: Text('Sala Market'),
            actions: [
              IconButton(
                onPressed: () {
                  navigateto(context, SearchScreen());
                },
                icon: Icon(Icons.search),
              ),
            ],
          ),
          body: cubit.screnns[cubit.currentIndex],
          bottomNavigationBar: BottomNavigationBar(
            items: cubit.bottomitems,
            onTap: (index) {
              cubit.BottomNavChange(index);
            },
            currentIndex: cubit.currentIndex,
          ),
        );
      },
    );
  }
}

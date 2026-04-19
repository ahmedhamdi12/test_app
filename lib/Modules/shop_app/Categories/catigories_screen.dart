import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_app/layout/ShopLayout/Cubit/cubit.dart';
import 'package:test_app/layout/ShopLayout/Cubit/states.dart';

class CatigoriesScreen extends StatelessWidget {
  const CatigoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ShopCubit, ShopStates>(
      listener: (context, state) {},
      builder: (context, state) {
        var cubit = ShopCubit.get(context);
        // if (state is ShopErrorCategoryState) {
        //   return Center(child: Text('Error loading Categories'));
        // }

        // if (cubit.categorymodel == null) {
        //   return const Center(child: CircularProgressIndicator());
        // }

        final categories = cubit.categorymodel!.data!.categories;

        if (categories.isEmpty) {
          return const Center(child: Text('No categories available'));
        }
        return ListView.separated(
          itemCount: categories.length,
          separatorBuilder: (context, index) => Padding(
            padding: const EdgeInsets.all(20.0),
            child: Divider(height: 1),
          ),
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.all(20.0),
              child: Text(categories[index].name),
            );
          },
        );
      },
    );
  }
}

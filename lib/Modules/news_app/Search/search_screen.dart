import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_app/layout/NewsLayout/Cubit/cubit.dart';
import 'package:test_app/layout/NewsLayout/Cubit/states.dart';
import 'package:test_app/shared/components/components.dart';

class SearchScreen extends StatelessWidget {
  SearchScreen({super.key});
  var searchController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<NewsCubit, NewsStates>(
      listener: (context, state) {},
      builder: (context, state) {
        var list = NewsCubit.get(context).search;
        return Scaffold(
          appBar: AppBar(),
          body: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: defaultFormField(
                  controller: searchController,
                  keyboardType: TextInputType.text,
                  validator: (value) {
                    if (value!.isEmpty) {
                      return 'Search field cannot be empty';
                    }
                    return null;
                  },
                  label: 'Search',
                  prefixIcon: Icons.search,
                  onChange: (value) {
                    NewsCubit.get(context).getSearch(value);
                  },
                ),
              ),

              Expanded(
                child: list.isEmpty
                    ? const Center(child: Text('No results'))
                    : ListView.separated(
                        physics: const BouncingScrollPhysics(),
                        itemBuilder: (context, index) =>
                            itemArticleBuilder(list[index], context),
                        separatorBuilder: (context, index) =>
                            const SizedBox(height: 10.0),
                        itemCount: list.length,
                      ),
              ),
            ],
          ),
        );
      },
    );
  }
}

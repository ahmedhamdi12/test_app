import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_app/Models/shopmodels/ProductModel/product_model.dart';
import 'package:test_app/Modules/shop_app/Search/cubit/cubit.dart';
import 'package:test_app/Modules/shop_app/Search/cubit/states.dart';
import 'package:test_app/layout/ShopLayout/Cubit/cubit.dart';
import 'package:test_app/shared/components/components.dart';

class SearchScreen extends StatelessWidget {
  SearchScreen({super.key});
  
  final searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => SearchCubit(),
      child: BlocConsumer<SearchCubit, SearchStates>(
        listener: (context, state) {},
        builder: (context, state) {
          var allProducts = ShopCubit.get(context).productmodel?.data?.products ?? [];
          
          return Scaffold(
            appBar: AppBar(
              title: const Text('Search Products'),
            ),
            body: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  defaultFormField(
                    controller: searchController,
                    keyboardType: TextInputType.text,
                    validator: (String? value) {
                      if (value!.isEmpty) {
                        return 'Enter text to search';
                      }
                      return null;
                    },
                    onChange: (String text) {
                      SearchCubit.get(context).search(text, allProducts);
                    },
                    label: 'Search',
                    prefixIcon: Icons.search,
                  ),
                  const SizedBox(height: 10.0),
                  if (state is SearchLoadingState)
                    const LinearProgressIndicator(),
                  if (state is SearchSuccessState)
                    Expanded(
                      child: ListView.separated(
                        itemBuilder: (context, index) => buildListProduct(state.products[index], context),
                        separatorBuilder: (context, index) => const Divider(),
                        itemCount: state.products.length,
                      ),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget buildListProduct(Product model, context) => Padding(
        padding: const EdgeInsets.all(20.0),
        child: SizedBox(
          height: 120.0,
          child: Row(
            children: [
              Container(
                width: 120.0,
                height: 120.0,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10.0),
                  image: DecorationImage(
                    image: NetworkImage(model.thumbnail),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(width: 20.0),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      model.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const Spacer(),
                    Row(
                      children: [
                        Text(
                          '\$${model.price.toString()}',
                          style: const TextStyle(
                            color: Colors.green,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
}
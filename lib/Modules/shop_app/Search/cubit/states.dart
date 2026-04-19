import 'package:test_app/Models/shopmodels/ProductModel/product_model.dart';

abstract class SearchStates {}

class SearchInitialState extends SearchStates {}

class SearchLoadingState extends SearchStates {}

class SearchSuccessState extends SearchStates {
  final List<Product> products;

  SearchSuccessState(this.products);
}

class SearchErrorState extends SearchStates {
  final String error;

  SearchErrorState(this.error);
}

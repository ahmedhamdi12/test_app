import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_app/Models/shopmodels/ProductModel/product_model.dart';
import 'package:test_app/Modules/shop_app/Search/cubit/states.dart';

class SearchCubit extends Cubit<SearchStates> {
  SearchCubit() : super(SearchInitialState());

  static SearchCubit get(context) => BlocProvider.of(context);

  void search(String text, List<Product> allProducts) {
    emit(SearchLoadingState());
    
    // Simulate network delay or just process locally
    final results = allProducts.where((product) {
      final query = text.toLowerCase();
      return product.title.toLowerCase().contains(query) ||
             product.description.toLowerCase().contains(query) ||
             product.category.toLowerCase().contains(query);
    }).toList();
    
    emit(SearchSuccessState(results));
  }
}

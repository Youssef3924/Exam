import 'package:exam/cubit/products_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../api_service.dart';

class ProductsCubit extends Cubit<ProductsState> {
  ProductsCubit() : super(ProductsInitial());

  final ApiService apiService = ApiService();

  void getProducts() async {
    try {
      emit(ProductsLoading());

      final products = await apiService.getProducts();

      emit(ProductsSuccess(products));
    } catch (e) {
      emit(ProductsError(e.toString()));
    }
  }
}

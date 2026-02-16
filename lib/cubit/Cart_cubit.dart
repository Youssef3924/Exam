import 'package:bloc/bloc.dart';

import '../models/product.dart';
import 'Cart_states.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit() : super(CartInitial());

  final List<Product> cartItems = [];

  void addToCart(Product product) {
    cartItems.add(product);
    emit(CartUpdated(List.from(cartItems)));
  }

  int get itemsCount => cartItems.length;
}
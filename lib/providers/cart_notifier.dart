import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:riverpod_files/models/product.dart';

part 'cart_notifier.g.dart';

@riverpod
class CartNotifier extends _$CartNotifier {
  // this is initial value
  @override
  Set<Product> build() {
    return {};
  }

//methods to update state
  void addProduct(Product product){
    if (!state.contains(product)){
      state = {...state, product};
    }
  }

  void removeProduct(Product product){
    if (state.contains(product)){
      state = state.where((p) => p.id != product.id).toSet();
    }
  }
}

// // Makes the notifierProvider be available globally,
// // tells how its invoked first time the notifier is called
// // () => CartNotifier() which calls build with initial state
// final cartNotifierProvider = NotifierProvider<CartNotifier, Set<Product>>(() {
//   return CartNotifier();
// });


@riverpod
int cartTotal(ref){
  final cartProducts = ref.watch(cartProvider);
  int totalAmount = 0;

  for (Product p in cartProducts){
    totalAmount += p.price;
  }
  return totalAmount;
}
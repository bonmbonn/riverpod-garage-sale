import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_files/models/product.dart';

class CartNotifier extends Notifier<Set<Product>> {
  // this is initial value
  @override
  Set<Product> build() {
    return {
      const Product(id: '4', title: 'Red Backpack', price: 14, image: 'assets/products/backpack.png'),
    };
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

// Makes the notifierProvider be available globally,
// tells how its invoked first time the notifier is called
// () => CartNotifier() which calls build with initial state
final cartNotifierProvider = NotifierProvider<CartNotifier, Set<Product>>(() {
  return CartNotifier();
});

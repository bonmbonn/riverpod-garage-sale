import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_files/providers/cart_notifier.dart';

class CartScreen extends ConsumerStatefulWidget {
  const CartScreen({super.key});

  @override
  ConsumerState<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends ConsumerState<CartScreen> {
  bool showCoupon = true;

  @override
  Widget build(BuildContext context) {
    final cartProducts = ref.watch(cartProvider); // gets state of the notifier and subscribes the widget to it
    final totalAmount = ref.watch(cartTotalProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Cart'),
        centerTitle: true,
        // actions: [],
      ),
      body: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.all(30),
          child: Column(
            children: [
              Column(
                children: cartProducts.map((product) {
                  return Container(
                    padding: const EdgeInsets.only(top: 10, bottom: 10),
                    child: Row(
                      children: [
                        Image.asset(product.image, width: 50, height: 50,),
                        const SizedBox(width: 15),
                        Text(product.title),
                        const Spacer(),
                        Text('${product.price.toString()}\$'),
                        const SizedBox(width: 15,),
                        TextButton(
                          onPressed: () {
                            ref.read(cartProvider.notifier).removeProduct(product);
                          },
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.all(10),
                            minimumSize: Size.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,),
                          child: const Text('X'),
                        )
                      ],
                    ),
                  );
                }).toList(), // output cart products here
              ),
              const SizedBox(height: 20),
              Text('Total amount: $totalAmount\$', style: const TextStyle(fontWeight: FontWeight.w500),)
              // output totals here
            ],
          ),
        ),
      ),
    );
  }
}
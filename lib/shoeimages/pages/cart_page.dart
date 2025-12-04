import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/cart.dart';
import 'cart_items.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Cart"),
      ),

      body: Consumer<Cart>(
        builder: (context, value, child) {
          return ListView.builder(
            itemCount: value.getUserCart().length,
            itemBuilder: (context, index) {
              final shoe = value.getUserCart()[index];
              return CartItem(shoe: shoe);
            },
          );
        },
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../../models/shoe.dart';

class CartItem extends StatelessWidget {
  final Shoe shoe;

  const CartItem({super.key, required this.shoe});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Image.asset(
        shoe.imagepath,
        height: 50,
      ),
      title: Text(shoe.name),
      subtitle: Text("RS ${shoe.price}"),
    );
  }
}

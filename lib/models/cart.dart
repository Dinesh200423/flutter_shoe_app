import 'package:flutter/material.dart';
import 'shoe.dart';

class Cart extends ChangeNotifier {
  // shop items
  List<Shoe> shoeShop = [
    Shoe(
      name: 'air jordan purple',
      price: '2499',
      imagepath: 'lib/shoeimages/shoe5.png',
      description: 'Premium low-top Air Jordan sneakers.',
    ),
    Shoe(
      name: 'air jordan white',
      price: '2899',
      imagepath: 'lib/shoeimages/shoe6.png',
      description: 'Premium white Air Jordan sneakers.',
    ),
    Shoe(
      name: 'air jordan green',
      price: '2199',
      imagepath: 'lib/shoeimages/shoe7.png',
      description: 'Premium green Air Jordan sneakers.',
    ),
  ];

  List<Shoe> userCart = [];

  List<Shoe> getShoeList() => shoeShop;
  List<Shoe> getUserCart() => userCart;

  void addItemToCart(Shoe shoe) {
    userCart.add(shoe);
    notifyListeners();
  }

  void removeItemFromCart(Shoe shoe) {
    userCart.remove(shoe);
    notifyListeners();
  }
}

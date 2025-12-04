import 'package:flutter/material.dart';
import 'package:new_ecommerce_app/shoeimages/pages/intro_page.dart';
import 'package:provider/provider.dart';
import 'models/cart.dart';
import 'shoeimages/pages/home_page.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => Cart(),
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Intropage(),
      ),
    ),
  );
}

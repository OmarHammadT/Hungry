import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/Widgets/cart_tile.dart';
import 'package:hungry/Widgets/checkout_sheet.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 15.0, vertical: 30),
        child: ListView.separated(
          separatorBuilder: (context, index) => Gap(20),
          itemCount: 10,
          padding: EdgeInsets.only(bottom: 120, top: 50),
          itemBuilder: (context, index) => CartTile(
            productimage: 'lib/Assets/Test.png',
            productname: 'Veggie Burger',
          ),
        ),
      ),
      bottomSheet: CheckoutSheet(),
    );
  }
}

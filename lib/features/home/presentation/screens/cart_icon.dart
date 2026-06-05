import 'package:flutter/material.dart';

class CartIcon extends StatefulWidget {
  const CartIcon({super.key});

  @override
  State<CartIcon> createState() => _CartIconState();
}

class _CartIconState extends State<CartIcon> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('CartIcon'),
      ),
      body: const Center(
        child: Text('Hello from CartIcon'),
      ),
    );
  }
}
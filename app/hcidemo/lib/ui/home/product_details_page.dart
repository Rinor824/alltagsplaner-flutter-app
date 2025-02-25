import 'package:flutter/material.dart';

class ProductDetailsPage extends StatelessWidget {
  final String id;

  const ProductDetailsPage({required this.id, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Product #$id'),
      ),
      body: Center(
        child: Text('Viewing details for product $id'),
      ),
    );
  }
}
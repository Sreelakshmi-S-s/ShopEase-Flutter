import 'package:flutter/material.dart';
import '../models/product.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  final VoidCallback onAdd;

  const ProductCard({super.key, required this.product, required this.onAdd});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.grey[900],
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            child: Image.asset(product.image, fit: BoxFit.contain),
          ),
          Text(product.name, style: const TextStyle(fontWeight: FontWeight.bold)),
          Text('₹${product.price}', style: const TextStyle(color: Colors.tealAccent)),
          const SizedBox(height: 5),
          ElevatedButton(
            onPressed: onAdd,
            child: const Text('Add to Cart'),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'app_routes.dart';

class ProductsScreen extends StatelessWidget {
  const ProductsScreen({super.key});

  final List<Map<String, dynamic>> products = const [
    {'name': 'Fresh Matooke', 'price': 15000},
    {'name': 'Irish Potatoes', 'price': 8000},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Products')),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          return Card(
            margin: const EdgeInsets.all(8),
            child: ListTile(
              leading: const Icon(Icons.shopping_cart, color: Color.fromARGB(255, 93, 55, 233)),
              title: Text(product['name']),
              subtitle: Text('UGX ${product['price']}'),
              onTap: () {
                Navigator.pushNamed(
                  context,
                  AppRoutes.third,
                  arguments: {
                    'name': product['name'],
                    'price': product['price'],
                  },
                );
              },
            ),
          );
        },
      ),
    );
  }
}
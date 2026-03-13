import 'package:flutter/material.dart';

class ThirdScreen extends StatelessWidget {
  const ThirdScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Retrieve arguments
    final args = ModalRoute.of(context)?.settings.arguments;
    String productName = 'Unknown';
    int price = 0;

    if (args != null && args is Map<String, dynamic>) {
      productName = args['name'] ?? 'Unknown';
      price = args['price'] ?? 0;
    }

    return Scaffold(
      appBar: AppBar(title: Text(productName)),
      body: Center(
        child: GestureDetector(
          onTap: () => Navigator.pop(context), // Tap image to go back
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Image (replace with your own asset)
              Image.asset(
                'assets/images/product.jpg', // Change path as needed
                width: 200,
                height: 200,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 200,
                    height: 200,
                    color: Colors.grey[300],
                    child: const Icon(Icons.image_not_supported, size: 50),
                  );
                },
              ),
              const SizedBox(height: 20),
              Text(
                productName,
                style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              Text(
                'UGX $price',
                style: const TextStyle(fontSize: 24, color: Color.fromARGB(255, 96, 85, 247)),
              ),
              const SizedBox(height: 20),
              const Text('Tap the image to go back'),
            ],
          ),
        ),
      ),
    );
  }
}


class AppRoutes {
  static const String home = '/';
  static const String second = '/second';
  static const String third = '/third';
  static const String products = '/products';
  static const String profile = '/profile';
  static const String settings = '/settings';
}



// import 'package:flutter/material.dart';
// import 'package:navigation_basics/home_screen.dart';
// import 'package:navigation_basics/details_screen.dart';

// void main() {
// runApp(MaterialApp(
// initialRoute: '/',
// routes: {
// '/': (context) => HomeScreen(),
// // '/products': (context) => ProductsScreen(),

// '/detail': (context) => DetailScreen(),
// // '/settings': (context) => SettingsScreen(),
// },
// ));
// }
// // Navigator.pushNamed(context, '/products'); // Go to products
// Navigator.pushReplacementNamed(context, 'no going back'); // Replace (no going back)
// Navigator.pushNamedAndRemoveUntil( // Clear stack
// context, 'no going back, (route) => false
// );
// // Sending data:
// Navigator.pushNamed(context, '/detail',
// arguments: {'name': 'Ugali', 'price': 5000},
// );
// // Receiving data:
// class DetailScreen extends StatelessWidget {
// @override
// Widget build(BuildContext context) {
// final args = ModalRoute.of(context)!.settings.arguments
// as Map;
// return Scaffold(
// appBar: AppBar(title: Text(args['name'])),
// body: Center(child: Text('Price: UGX ${args['price']}')),
// );
// }
// }
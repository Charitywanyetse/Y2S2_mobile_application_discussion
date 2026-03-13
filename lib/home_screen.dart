import 'package:flutter/material.dart';
import 'app_routes.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Welcome to Home Screen!',
              style: TextStyle(fontSize: 20),
            ),
            const SizedBox(height: 30),
            // Button to Second Screen
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, AppRoutes.second);
              },
              child: const Text('Go to Second Screen'),
            ),
            const SizedBox(height: 20),
            // Button to Third Screen with data
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(
                  context,
                  AppRoutes.third,
                  arguments: {
                    'name': 'Fresh Matooke',
                    'price': 15000,
                  },
                );
              },
              child: const Text(' Third Screen'),
            ),
          ],
        ),
      ),
    );
  }
}



// import 'package:flutter/material.dart';
// void main() => runApp(MaterialApp(home: HomeScreen()));
// class HomeScreen extends StatelessWidget {
// @override
// Widget build(BuildContext context) {
// return Scaffold(
// appBar: AppBar(title: Text('Home Screen')),
// body: Center(
// child: ElevatedButton(
// onPressed: () {
// Navigator.push(
// context,
// MaterialPageRoute(builder: (context) => SecondScreen()),
// );
// },
// child: Text('Go to Second Screen'),
// ),
// ),
// );
// }
// }
// class SecondScreen extends StatelessWidget {
// @override
// Widget build(BuildContext context) {
// return Scaffold(
// appBar: AppBar(title: Text('Second Screen')),
// body: Center(
// child: ElevatedButton(
// onPressed: () => Navigator.pop(context),
// child: Text('Go Back'),
// ),
// ),
// );
// }
// }
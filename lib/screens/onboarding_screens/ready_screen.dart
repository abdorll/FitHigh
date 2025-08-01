import 'package:fithigh/widgets/app_spacing.dart';
import 'package:flutter/material.dart';

class ReadyScreen extends StatelessWidget {
  static const String routeName = '/readyScreen';
  const ReadyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.check_circle, size: 100, color: Colors.green),
            YMargin(32),
            Text(
              'You are set to start your healthy journey',
              style: TextStyle(fontSize: 20),
              textAlign: TextAlign.center,
            ),
            YMargin(32),
            ElevatedButton(
              onPressed: () {
                // Navigate to home or dashboard
              },
              child: Text('Let\'s go!'),
            ),
          ],
        ),
      ),
    );
  }
}

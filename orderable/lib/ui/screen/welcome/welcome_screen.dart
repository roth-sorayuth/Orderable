import 'package:flutter/material.dart';
import '../../widget/my_button.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({
    super.key,
    required this.onStartPressed,
  });

  final VoidCallback onStartPressed;

  @override
  Widget build(BuildContext context) {
    return Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Image.asset(
              'assets/logo.png',
              fit: BoxFit.cover,
            ),
          ),
          const Text(
            'Welcome to Orderable!',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          
          AppButton(
            onPressed: onStartPressed,
            icon: Icons.arrow_forward,
             'Start Ordering',
          )
        ],
      
    );
  }
}
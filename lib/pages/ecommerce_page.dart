import 'package:flutter/material.dart';

class EcommercePage extends StatelessWidget {
  const EcommercePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Marketplace'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: const Center(
        child: Text(
          'E-commerce Page Coming Soon!',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

class BagScreen extends StatelessWidget {
  const BagScreen({super.key});
  static const routerName = '/bag';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Bag Screen')),
      body: const Center(child: Text('This is the Bag Screen')),
    );
  }
}

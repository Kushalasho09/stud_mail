import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Stud Mail')),
      body: Center(
        child: ElevatedButton(
          onPressed: () => Get.toNamed('/result'),
          child: const Text('Send Emails'),
        ),
      ),
    );
  }
}

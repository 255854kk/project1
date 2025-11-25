import 'package:flutter/material.dart';
import 'doctor.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Welcome to Doctor Page "),
        centerTitle: true,
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const DoctorPage()),
            );
          },
          child: const Text("Go to Doctor Page"),
        ),
      ),
    );
  }
}

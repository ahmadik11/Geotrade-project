import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Image Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const ShowImagesPage(),
    );
  }
}

class ShowImagesPage extends StatelessWidget {
  const ShowImagesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Mineral Showcase")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Gold",
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              "Gold is a precious metal used for jewelry, electronics, "
              "investment, and currency. Below are sample images of gold.",
              style: TextStyle(fontSize: 16, height: 1.5),
            ),
            const SizedBox(height: 20),

            // First image
            Image.asset(
              'images/Gold1.jpg',
              fit: BoxFit.cover,
              width: double.infinity,
            ),
            const SizedBox(height: 20),

            // Second image
            Image.asset(
              'images/gold2.jpg',
              fit: BoxFit.cover,
              width: double.infinity,
            ),
          ],
        ),
      ),
    );
  }
}

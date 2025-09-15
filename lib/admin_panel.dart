// admin_panel.dart
import 'package:flutter/material.dart';

class AdminPanelPage extends StatefulWidget {
  const AdminPanelPage({super.key});

  @override
  State<AdminPanelPage> createState() => _AdminPanelPageState();
}

class _AdminPanelPageState extends State<AdminPanelPage> {
  final TextEditingController mineralNameController = TextEditingController();
  final TextEditingController mineralDescController = TextEditingController();
  final TextEditingController productNameController = TextEditingController();
  final TextEditingController productPriceController = TextEditingController();

  final List<Map<String, String>> addedMinerals = [];
  final List<Map<String, String>> addedProducts = [];

  @override
  Widget build(BuildContext context) {
    final gold = Theme.of(context).primaryColor;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Panel'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Add Mineral Resource',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: mineralNameController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Mineral Name',
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: mineralDescController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Mineral Description',
              ),
              maxLines: 2,
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () {
                if (mineralNameController.text.trim().isEmpty) return;
                setState(() {
                  addedMinerals.add({
                    'name': mineralNameController.text.trim(),
                    'desc': mineralDescController.text.trim(),
                  });
                  mineralNameController.clear();
                  mineralDescController.clear();
                });
              },
              style: ElevatedButton.styleFrom(backgroundColor: gold),
              child: const Text('Add Mineral'),
            ),
            const SizedBox(height: 16),
            const Divider(),
            const SizedBox(height: 16),
            const Text(
              'Add Store Product',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: productNameController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Product Name',
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: productPriceController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Product Price',
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () {
                if (productNameController.text.trim().isEmpty ||
                    productPriceController.text.trim().isEmpty) {
                  return;
                }
                setState(() {
                  addedProducts.add({
                    'name': productNameController.text.trim(),
                    'price': productPriceController.text.trim(),
                  });
                  productNameController.clear();
                  productPriceController.clear();
                });
              },
              style: ElevatedButton.styleFrom(backgroundColor: gold),
              child: const Text('Add Product'),
            ),
            const SizedBox(height: 16),
            const Divider(),
            const SizedBox(height: 16),
            const Text(
              'Current Minerals',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            ...addedMinerals.map(
              (m) => ListTile(
                title: Text(m['name'] ?? ''),
                subtitle: Text(m['desc'] ?? ''),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Current Products',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            ...addedProducts.map(
              (p) => ListTile(
                title: Text(p['name'] ?? ''),
                subtitle: Text('₦${p['price']}'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// store_page.dart
import 'package:flutter/material.dart';
import 'checkoutpage.dart';
import 'explore.dart';
import 'dart:math';

class StorePage extends StatefulWidget {
  const StorePage({super.key});

  @override
  State<StorePage> createState() => _StorePageState();
}

class _StorePageState extends State<StorePage> {
  final Random _random = Random();

  final List<Map<String, dynamic>> products = [];

  final List<Map<String, dynamic>> cart = [];
  late List<int> quantities;

  @override
  void initState() {
    super.initState();

    // Initialize products with random availability
    final baseProducts = [
      {
        'id': 'p1',
        'name': 'Gold Ore',
        'price': 50000,
        'icon': Icons.auto_awesome,
        'type': 'Metallic',
      },
      {
        'id': 'p2',
        'name': 'Tin Ore',
        'price': 15000,
        'icon': Icons.adb,
        'type': 'Metallic',
      },
      {
        'id': 'p3',
        'name': 'Limestone',
        'price': 8000,
        'icon': Icons.landscape,
        'type': 'Non-Metallic',
      },
      {
        'id': 'p4',
        'name': 'Coal',
        'price': 12000,
        'icon': Icons.fireplace,
        'type': 'Non-Metallic',
      },
      {
        'id': 'p5',
        'name': 'Iron Ore',
        'price': 20000,
        'icon': Icons.build,
        'type': 'Metallic',
      },
      {
        'id': 'p6',
        'name': 'Copper Ore',
        'price': 18000,
        'icon': Icons.build,
        'type': 'Metallic',
      },
      {
        'id': 'p7',
        'name': 'Zinc Ore',
        'price': 16000,
        'icon': Icons.shield,
        'type': 'Metallic',
      },
      {
        'id': 'p8',
        'name': 'Gypsum',
        'price': 7000,
        'icon': Icons.layers,
        'type': 'Non-Metallic',
      },
      {
        'id': 'p9',
        'name': 'Salt',
        'price': 5000,
        'icon': Icons.spa,
        'type': 'Non-Metallic',
      },
      {
        'id': 'p10',
        'name': 'Diamond',
        'price': 120000,
        'icon': Icons.diamond,
        'type': 'Non-Metallic',
      },
    ];

    // Add availability randomly
    for (var p in baseProducts) {
      p['availableQty'] =
          _random.nextBool() ? _random.nextInt(200) + 50 : 0; // 0 = unavailable
      products.add(p);
    }

    quantities = List<int>.filled(products.length, 1);
  }

  void addToCart(Map<String, dynamic> product, int qty) {
    if (product['availableQty'] == 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${product['name']} is currently unavailable.')),
      );
      return;
    }

    setState(() {
      final idx = cart.indexWhere((c) => c['id'] == product['id']);
      if (idx >= 0) {
        final existing = cart[idx];
        final int current =
            existing['quantity'] is int
                ? existing['quantity'] as int
                : int.tryParse(existing['quantity'].toString()) ?? 0;
        existing['quantity'] = current + qty;
      } else {
        cart.add({
          'id': product['id'],
          'name': product['name'],
          'price': product['price'],
          'quantity': qty,
          'icon': product['icon'],
          'type': product['type'],
        });
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${product['name']} x$qty added to cart')),
    );
  }

  int get totalAmount {
    return cart.fold<int>(0, (sum, item) {
      final int price =
          item['price'] is int
              ? item['price'] as int
              : int.tryParse(item['price'].toString()) ?? 0;
      final int qty =
          item['quantity'] is int
              ? item['quantity'] as int
              : int.tryParse(item['quantity'].toString()) ?? 0;
      return sum + price * qty;
    });
  }

  void showCartSheet() {
    final Color gold = Colors.amber;
    showModalBottomSheet(
      context: context,
      backgroundColor:
          Theme.of(context).brightness == Brightness.dark
              ? Colors.grey[900]
              : Colors.white,
      isScrollControlled: true,
      builder:
          (ctx) => Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '🛒 Your Cart',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: gold,
                        fontSize: 18,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.pop(ctx),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                if (cart.isEmpty)
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Text(
                      'Your cart is empty.',
                      style: TextStyle(
                        color:
                            Theme.of(context).brightness == Brightness.dark
                                ? Colors.white70
                                : Colors.black54,
                      ),
                    ),
                  )
                else
                  ...cart.map((item) {
                    return ListTile(
                      leading: Icon(item['icon'], color: gold),
                      title: Text(item['name']),
                      subtitle: Text(
                        '${item['quantity']} kg × ₦${item['price']} = ₦${(item['quantity'] as int) * (item['price'] as int)}',
                      ),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete_outline),
                        onPressed: () {
                          setState(() {
                            cart.removeWhere((c) => c['id'] == item['id']);
                          });
                          Navigator.pop(ctx);
                        },
                      ),
                    );
                  }),
                const Divider(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Total',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      '₦$totalAmount',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed:
                      cart.isEmpty
                          ? null
                          : () {
                            Navigator.pop(ctx);
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder:
                                    (c) => CheckoutPage(
                                      cartItems: cart,
                                      totalAmount: totalAmount,
                                    ),
                              ),
                            );
                          },
                  child: const Text('Proceed to Checkout'),
                ),
              ],
            ),
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool dark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mineral Store'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          TextButton(
            onPressed: () {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(const SnackBar(content: Text('Auth coming soon')));
            },
            child: Text(
              'Login / Signup',
              style: TextStyle(
                color: dark ? Colors.amber : Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          IconButton(
            icon: Icon(Icons.shopping_cart, color: Colors.amber),
            onPressed: showCartSheet,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            ElevatedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ExplorePage()),
                );
              },
              icon: const Icon(Icons.info_outline),
              label: const Text('View Mineral Details'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.amber,
                foregroundColor: Colors.black,
                padding: const EdgeInsets.symmetric(
                  vertical: 14,
                  horizontal: 18,
                ),
                textStyle: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.builder(
                itemCount: products.length,
                itemBuilder: (context, index) {
                  final p = products[index];
                  final Gradient bgGradient =
                      p['type'] == 'Metallic'
                          ? const LinearGradient(
                            colors: [Color(0xFFFFD700), Colors.black87],
                          )
                          : const LinearGradient(
                            colors: [Colors.teal, Colors.lightGreenAccent],
                          );

                  return MouseRegion(
                    cursor: SystemMouseCursors.click,
                    child: GestureDetector(
                      onTap: () => addToCart(p, quantities[index]),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          gradient: bgGradient,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black26,
                              blurRadius: 6,
                              offset: const Offset(2, 4),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                CircleAvatar(
                                  radius: 28,
                                  backgroundColor: Colors.white.withOpacity(
                                    0.3,
                                  ),
                                  child: Icon(
                                    p['icon'],
                                    color: Colors.white,
                                    size: 30,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        p['name'],
                                        style: const TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        '₦${p['price']} per kg',
                                        style: const TextStyle(
                                          fontSize: 16,
                                          color: Colors.white70,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        p['availableQty'] == 0
                                            ? 'Unavailable'
                                            : '${p['availableQty']} kg available',
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.bold,
                                          color:
                                              p['availableQty'] == 0
                                                  ? Colors.redAccent
                                                  : Colors.white,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Chip(
                                        label: Text(
                                          p['type'],
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        backgroundColor: Colors.black26,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    IconButton(
                                      icon: const Icon(
                                        Icons.remove_circle_outline,
                                        color: Colors.white,
                                      ),
                                      onPressed: () {
                                        if (quantities[index] > 1) {
                                          setState(() => quantities[index]--);
                                        }
                                      },
                                    ),
                                    Text(
                                      '${quantities[index]} kg',
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    IconButton(
                                      icon: const Icon(
                                        Icons.add_circle_outline,
                                        color: Colors.white,
                                      ),
                                      onPressed:
                                          () => setState(
                                            () => quantities[index]++,
                                          ),
                                    ),
                                  ],
                                ),
                                Row(
                                  children: [
                                    ElevatedButton(
                                      onPressed: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (_) => const ExplorePage(),
                                          ),
                                        );
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.blueGrey,
                                        foregroundColor: Colors.white,
                                      ),
                                      child: const Text('Details'),
                                    ),
                                    const SizedBox(width: 8),
                                    ElevatedButton(
                                      onPressed:
                                          p['availableQty'] == 0
                                              ? null
                                              : () => addToCart(
                                                p,
                                                quantities[index],
                                              ),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.amber,
                                        foregroundColor: Colors.black,
                                      ),
                                      child: const Text('Add'),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'checkoutpage.dart';

class CartPage extends StatefulWidget {
  final List<Map<String, dynamic>> cartItems;

  const CartPage({super.key, required this.cartItems});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  int getTotalAmount() {
    int total = 0;
    for (var item in widget.cartItems) {
      total += (item['price'] * item['quantity']) as int;
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    final Color gold = Theme.of(context).primaryColor;
    final bool dark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Cart'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          TextButton(
            onPressed: () {
              // TODO: Add login/signup navigation
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Login/Signup tapped')),
              );
            },
            child: Text(
              'Login / Signup',
              style: TextStyle(color: gold, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
      body:
          widget.cartItems.isEmpty
              ? Center(
                child: Text(
                  'Your cart is empty!',
                  style: TextStyle(
                    fontSize: 16,
                    color: dark ? Colors.white70 : Colors.black54,
                  ),
                ),
              )
              : ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: widget.cartItems.length,
                itemBuilder: (context, index) {
                  final item = widget.cartItems[index];
                  return Card(
                    elevation: 2,
                    margin: const EdgeInsets.only(bottom: 12),
                    child: ListTile(
                      leading: Icon(item['icon'], color: gold),
                      title: Text(
                        item['name'],
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text(
                        '${item['quantity']} × ₦${item['price']} = ₦${item['quantity'] * item['price']}',
                      ),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () {
                          setState(() {
                            widget.cartItems.removeAt(index);
                          });
                        },
                      ),
                    ),
                  );
                },
              ),
      bottomNavigationBar:
          widget.cartItems.isEmpty
              ? null
              : Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: dark ? Colors.grey[900] : Colors.grey[200],
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 6,
                      offset: const Offset(0, -2),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Total: ₦${getTotalAmount()}',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder:
                                (_) => CheckoutPage(
                                  cartItems: widget.cartItems,
                                  totalAmount: getTotalAmount(),
                                ),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: gold,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 12,
                        ),
                      ),
                      child: const Text(
                        'Checkout',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),
    );
  }
}

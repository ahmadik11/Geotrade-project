// checkoutpage.dart
import 'package:flutter/material.dart';

class CheckoutPage extends StatefulWidget {
  final List<Map<String, dynamic>> cartItems;
  final int totalAmount;

  const CheckoutPage({
    super.key,
    required this.cartItems,
    required this.totalAmount,
  });

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  // --- Delivery Controllers ---
  final TextEditingController streetController = TextEditingController();
  final TextEditingController houseCompanyController = TextEditingController();
  final TextEditingController stateController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController notesController = TextEditingController();

  // --- Credit Card Controllers ---
  final TextEditingController cardNameController = TextEditingController();
  final TextEditingController cardNumberController = TextEditingController();
  final TextEditingController expiryController = TextEditingController();
  final TextEditingController cvvController = TextEditingController();

  String selectedPayment = 'Cash on Delivery';
  bool agreeTerms = false;

  void _confirmOrder() {
    if (streetController.text.trim().isEmpty ||
        houseCompanyController.text.trim().isEmpty ||
        stateController.text.trim().isEmpty ||
        phoneController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please fill in all required delivery details.'),
        ),
      );
      return;
    }
    if (!agreeTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('You must agree to the terms before placing an order.'),
        ),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Order placed successfully! 🎉'),
        backgroundColor: Theme.of(context).primaryColor,
      ),
    );
    Navigator.pop(context);
  }

  void _showTermsDialog() {
    showDialog(
      context: context,
      builder:
          (ctx) => AlertDialog(
            title: const Text('Terms & Conditions'),
            content: SizedBox(
              height: 250,
              child: SingleChildScrollView(
                child: Text(
                  "1. All sales are final.\n\n"
                  "2. Delivery timelines depend on your location.\n\n"
                  "3. Payments made via transfer/card must be confirmed before dispatch.\n\n"
                  "4. By placing an order, you agree to share your delivery details with us.\n\n"
                  "5. For disputes, please contact customer care.",
                  style: TextStyle(
                    color:
                        Theme.of(context).brightness == Brightness.dark
                            ? Colors.white70
                            : Colors.black87,
                  ),
                ),
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text("Close"),
              ),
            ],
          ),
    );
  }

  void _confirmTransfer() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Please wait for confirmation...")),
    );
  }

  @override
  Widget build(BuildContext context) {
    final Color gold = Colors.amber.shade700;
    final bool dark = Theme.of(context).brightness == Brightness.dark;

    InputDecoration inputDecoration(String label, String hint) {
      return InputDecoration(
        labelText: label,
        hintText: hint,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        filled: true,
        fillColor: dark ? Colors.grey[850] : Colors.grey[100],
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Checkout'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- Order Summary ---
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              margin: const EdgeInsets.symmetric(vertical: 8),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Order Summary',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                        color: gold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    if (widget.cartItems.isEmpty)
                      Center(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 40),
                          child: Text(
                            'Your cart is empty!',
                            style: TextStyle(
                              color: dark ? Colors.white70 : Colors.black54,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      )
                    else
                      ...widget.cartItems.map((item) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 6),
                          child: Row(
                            children: [
                              Icon(item['icon'], color: gold),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  item['name'],
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              Text(
                                '${item['quantity']} kg × ₦${item['price']}',
                                style: const TextStyle(fontSize: 16),
                              ),
                            ],
                          ),
                        );
                      }),
                    const Divider(height: 24, thickness: 1),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Total',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                        Text(
                          '₦${widget.totalAmount}',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // --- Delivery Details ---
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              margin: const EdgeInsets.symmetric(vertical: 8),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Delivery Details',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                        color: gold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: streetController,
                      decoration: inputDecoration(
                        'Street Name',
                        'Enter your street name',
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: houseCompanyController,
                      decoration: inputDecoration(
                        'House/Company NO.',
                        'Enter house or company name',
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: stateController,
                      decoration: inputDecoration('State', 'Enter your state'),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: phoneController,
                      keyboardType: TextInputType.phone,
                      decoration: inputDecoration(
                        'Phone Number',
                        'Enter a contact number',
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: notesController,
                      maxLines: 2,
                      decoration: inputDecoration(
                        'Additional Notes (optional)',
                        'Extra instructions for delivery',
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // --- Payment Method ---
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              margin: const EdgeInsets.symmetric(vertical: 8),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Payment Method',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                        color: gold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      value: selectedPayment,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        filled: true,
                        fillColor: dark ? Colors.grey[850] : Colors.grey[100],
                      ),
                      items: const [
                        DropdownMenuItem(
                          value: 'Cash on Delivery',
                          child: Text('Cash on Delivery'),
                        ),
                        DropdownMenuItem(
                          value: 'Bank Transfer',
                          child: Text('Bank Transfer'),
                        ),
                        DropdownMenuItem(
                          value: 'Credit/Debit Card',
                          child: Text('Credit/Debit Card'),
                        ),
                      ],
                      onChanged: (value) {
                        if (value != null)
                          setState(() => selectedPayment = value);
                      },
                    ),

                    // --- Dynamic Section Based on Payment ---
                    const SizedBox(height: 16),
                    if (selectedPayment == 'Bank Transfer') ...[
                      Text(
                        "Please transfer the total amount to the account below:",
                        style: TextStyle(
                          fontSize: 16,
                          color: dark ? Colors.white70 : Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: dark ? Colors.grey[800] : Colors.grey[200],
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              "Bank: Zenith Bank",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Text("Account Name: Mineral Resources Ltd."),
                            Text("Account Number: 1234567890"),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      ElevatedButton(
                        onPressed: _confirmTransfer,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: gold,
                          foregroundColor: Colors.black,
                        ),
                        child: const Text("Confirm Transfer"),
                      ),
                    ] else if (selectedPayment == 'Credit/Debit Card') ...[
                      TextField(
                        controller: cardNameController,
                        decoration: inputDecoration(
                          "Cardholder Name",
                          "Enter name on card",
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: cardNumberController,
                        keyboardType: TextInputType.number,
                        decoration: inputDecoration(
                          "Card Number",
                          "**** **** **** ****",
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: expiryController,
                              keyboardType: TextInputType.datetime,
                              decoration: inputDecoration(
                                "Expiry Date",
                                "MM/YY",
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: TextField(
                              controller: cvvController,
                              keyboardType: TextInputType.number,
                              obscureText: true,
                              decoration: inputDecoration("CVV", "***"),
                            ),
                          ),
                        ],
                      ),
                    ],

                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Checkbox(
                          value: agreeTerms,
                          onChanged:
                              (v) => setState(() => agreeTerms = v ?? false),
                        ),
                        Expanded(
                          child: Row(
                            children: [
                              Text(
                                "I agree to the ",
                                style: TextStyle(
                                  color: dark ? Colors.white70 : Colors.black87,
                                ),
                              ),
                              GestureDetector(
                                onTap: _showTermsDialog,
                                child: Text(
                                  "terms and conditions",
                                  style: TextStyle(
                                    color: gold,
                                    fontWeight: FontWeight.bold,
                                    decoration: TextDecoration.underline,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),
            // --- Place Order Button ---
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _confirmOrder,
                style: ElevatedButton.styleFrom(
                  backgroundColor: gold,
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  textStyle: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                  elevation: 6,
                ),
                child: const Text('Place Order'),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

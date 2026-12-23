import 'package:flutter/material.dart';

class CheckoutScreen extends StatefulWidget {
  final double total;
  final List<Map<String, dynamic>> cartItems;

  const CheckoutScreen({
    super.key,
    required this.total,
    required this.cartItems,
  });

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();
  final _cityController = TextEditingController(text: 'Skardu');
  final _bankController = TextEditingController();
  final _transactionController = TextEditingController();

  String paymentMethod = 'Cash on Delivery';

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _cityController.dispose();
    _bankController.dispose();
    _transactionController.dispose();
    super.dispose();
  }

  InputDecoration fieldDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon),
      border: const OutlineInputBorder(),
    );
  }

  void placeOrder() {
    if (!_formKey.currentState!.validate()) return;

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Order Submitted'),
        content: Text(
          'Thank you, ${_nameController.text.trim()}! Your Cloth Skardu order has been received.\n'
          'City: ${_cityController.text.trim()}\n'
          'Total: Rs. ${widget.total.toStringAsFixed(0)}\n'
          'Payment: $paymentMethod',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              Navigator.popUntil(context, (route) => route.isFirst);
            },
            child: const Text('Done'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Customer Details')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const Text(
              'Cloth Skardu - Order Form',
              style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text('Items: ${widget.cartItems.length}'),
            Text(
              'Total: Rs. ${widget.total.toStringAsFixed(0)}',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            TextFormField(
              controller: _nameController,
              decoration: fieldDecoration('Customer Name', Icons.person),
              validator: (value) =>
                  value == null || value.trim().isEmpty ? 'Enter customer name' : null,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _phoneController,
              keyboardType: TextInputType.phone,
              decoration: fieldDecoration('Phone Number', Icons.phone),
              validator: (value) =>
                  value == null || value.trim().length < 7 ? 'Enter a valid phone number' : null,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _addressController,
              maxLines: 2,
              decoration: fieldDecoration('Delivery Address', Icons.location_on),
              validator: (value) =>
                  value == null || value.trim().isEmpty ? 'Enter delivery address' : null,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _cityController,
              decoration: fieldDecoration('City', Icons.location_city),
              validator: (value) =>
                  value == null || value.trim().isEmpty ? 'Enter city' : null,
            ),
            const SizedBox(height: 18),
            DropdownButtonFormField<String>(
              value: paymentMethod,
              decoration: fieldDecoration('Payment Method', Icons.payment),
              items: const [
                DropdownMenuItem(value: 'Cash on Delivery', child: Text('Cash on Delivery')),
                DropdownMenuItem(value: 'Bank Transfer', child: Text('Bank Transfer')),
              ],
              onChanged: (value) {
                if (value != null) setState(() => paymentMethod = value);
              },
            ),
            if (paymentMethod == 'Bank Transfer') ...[
              const SizedBox(height: 14),
              TextFormField(
                controller: _bankController,
                decoration: fieldDecoration('Bank Name', Icons.account_balance),
                validator: (value) => paymentMethod == 'Bank Transfer' &&
                        (value == null || value.trim().isEmpty)
                    ? 'Enter bank name'
                    : null,
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _transactionController,
                decoration: fieldDecoration('Transaction ID', Icons.receipt_long),
                validator: (value) => paymentMethod == 'Bank Transfer' &&
                        (value == null || value.trim().isEmpty)
                    ? 'Enter transaction ID'
                    : null,
              ),
            ],
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: placeOrder,
                child: const Text('Place Order'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

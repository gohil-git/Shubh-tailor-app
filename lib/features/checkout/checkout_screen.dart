import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_colors.dart';
import '../../data/models/address.dart';
import '../../providers/auth_provider.dart';
import '../../providers/cart_provider.dart';
import '../../providers/order_provider.dart';
import '../cart/widgets/order_summary.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _line1 = TextEditingController();
  final _city = TextEditingController();
  final _state = TextEditingController();
  final _pincode = TextEditingController();

  String _payment = 'Cash on Delivery';
  bool _placing = false;

  static const _paymentMethods = [
    'Cash on Delivery',
    'UPI',
    'Credit / Debit Card',
  ];

  @override
  void initState() {
    super.initState();
    final user = context.read<AuthProvider>().user;
    if (user != null) {
      _name.text = user.name;
      _phone.text = user.phone;
    }
  }

  @override
  void dispose() {
    for (final c in [_name, _phone, _line1, _city, _state, _pincode]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _placeOrder() async {
    if (!_formKey.currentState!.validate()) return;
    final cart = context.read<CartProvider>();
    if (cart.isEmpty) return;

    setState(() => _placing = true);
    await Future<void>.delayed(const Duration(milliseconds: 600));
    if (!mounted) return;

    final order = context.read<OrderProvider>().placeOrder(
          items: cart.items,
          subtotal: cart.subtotal,
          shipping: cart.shipping,
          address: Address(
            fullName: _name.text.trim(),
            phone: _phone.text.trim(),
            line1: _line1.text.trim(),
            city: _city.text.trim(),
            state: _state.text.trim(),
            pincode: _pincode.text.trim(),
          ),
          paymentMethod: _payment,
        );
    cart.clear();
    if (!mounted) return;
    setState(() => _placing = false);
    context.pushReplacement('/order-success/${order.id}');
  }

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Checkout')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _section('Delivery Address'),
            const SizedBox(height: 12),
            _field(_name, 'Full name', icon: Icons.person_outline),
            _field(_phone, 'Phone', icon: Icons.phone_outlined,
                keyboard: TextInputType.phone, minLen: 10),
            _field(_line1, 'Address (house, street, area)',
                icon: Icons.home_outlined),
            Row(
              children: [
                Expanded(child: _field(_city, 'City')),
                const SizedBox(width: 12),
                Expanded(child: _field(_state, 'State')),
              ],
            ),
            _field(_pincode, 'Pincode',
                keyboard: TextInputType.number, minLen: 6),
            const SizedBox(height: 20),
            _section('Payment Method'),
            const SizedBox(height: 8),
            for (final method in _paymentMethods)
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(
                  _payment == method
                      ? Icons.radio_button_checked
                      : Icons.radio_button_unchecked,
                  color: _payment == method
                      ? AppColors.primary
                      : AppColors.textMuted,
                ),
                title: Text(method),
                onTap: () => setState(() => _payment = method),
              ),
            const SizedBox(height: 12),
            _section('Order Summary'),
            const SizedBox(height: 12),
            OrderSummary(
              subtotal: cart.subtotal,
              shipping: cart.shipping,
              total: cart.total,
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _placing || cart.isEmpty ? null : _placeOrder,
              child: _placing
                  ? const SizedBox(
                      height: 22,
                      width: 22,
                      child: CircularProgressIndicator(
                          strokeWidth: 2, color: Colors.white),
                    )
                  : const Text('Place Order'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _section(String title) => Text(title,
      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700));

  Widget _field(
    TextEditingController controller,
    String label, {
    IconData? icon,
    TextInputType? keyboard,
    int minLen = 1,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboard,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: icon != null ? Icon(icon) : null,
        ),
        validator: (v) {
          if (v == null || v.trim().isEmpty) return 'Required';
          if (v.trim().length < minLen) return 'Enter a valid $label';
          return null;
        },
      ),
    );
  }
}

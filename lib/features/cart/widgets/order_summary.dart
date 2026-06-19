import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/utils/formatters.dart';

class OrderSummary extends StatelessWidget {
  final double subtotal;
  final double shipping;
  final double total;

  const OrderSummary({
    super.key,
    required this.subtotal,
    required this.shipping,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _row('Subtotal', formatPrice(subtotal)),
        const SizedBox(height: 6),
        _row(
          'Shipping',
          shipping == 0 ? 'FREE' : formatPrice(shipping),
          valueColor: shipping == 0 ? AppColors.success : null,
        ),
        const Padding(
          padding: EdgeInsets.symmetric(vertical: 8),
          child: Divider(height: 1),
        ),
        _row('Total', formatPrice(total), bold: true),
      ],
    );
  }

  Widget _row(String label, String value,
      {bool bold = false, Color? valueColor}) {
    final style = TextStyle(
      fontSize: bold ? 16 : 14,
      fontWeight: bold ? FontWeight.w700 : FontWeight.w400,
      color: valueColor ?? (bold ? AppColors.textDark : AppColors.textMuted),
    );
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label,
            style: TextStyle(
                fontSize: bold ? 16 : 14,
                fontWeight: bold ? FontWeight.w700 : FontWeight.w400)),
        Text(value, style: style),
      ],
    );
  }
}

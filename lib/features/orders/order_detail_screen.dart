import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_colors.dart';
import '../../core/utils/formatters.dart';
import '../../core/widgets/app_network_image.dart';
import '../../core/widgets/empty_state.dart';
import '../../data/models/order.dart';
import '../../providers/order_provider.dart';
import '../cart/widgets/order_summary.dart';
import 'widgets/status_badge.dart';

class OrderDetailScreen extends StatelessWidget {
  final String orderId;
  const OrderDetailScreen({super.key, required this.orderId});

  @override
  Widget build(BuildContext context) {
    final order = context.watch<OrderProvider>().byId(orderId);

    if (order == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const EmptyState(
          icon: Icons.error_outline,
          title: 'Order not found',
          message: 'We could not find this order.',
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text('Order #${order.id}')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            children: [
              StatusBadge(status: order.status),
              const Spacer(),
              Text(formatDate(order.date),
                  style: const TextStyle(color: AppColors.textMuted)),
            ],
          ),
          const SizedBox(height: 16),
          _StatusTimeline(status: order.status),
          const SizedBox(height: 20),
          _label('Items'),
          const SizedBox(height: 8),
          ...order.items.map((line) => _OrderLineTile(line: line)),
          const SizedBox(height: 16),
          _label('Delivery Address'),
          const SizedBox(height: 8),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFEEEEEE)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(order.address.fullName,
                    style: const TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 4),
                Text(order.address.formatted,
                    style: const TextStyle(color: AppColors.textMuted)),
                const SizedBox(height: 4),
                Text('Phone: ${order.address.phone}',
                    style: const TextStyle(color: AppColors.textMuted)),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _label('Payment'),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.payments_outlined,
                  size: 20, color: AppColors.textMuted),
              const SizedBox(width: 8),
              Text(order.paymentMethod),
            ],
          ),
          const SizedBox(height: 20),
          _label('Bill Details'),
          const SizedBox(height: 12),
          OrderSummary(
            subtotal: order.subtotal,
            shipping: order.shipping,
            total: order.total,
          ),
        ],
      ),
    );
  }

  Widget _label(String text) => Text(text,
      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700));
}

class _OrderLineTile extends StatelessWidget {
  final OrderLine line;
  const _OrderLineTile({required this.line});

  @override
  Widget build(BuildContext context) {
    final variant =
        [line.size, line.color].where((e) => e.isNotEmpty).join(' • ');
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: AppNetworkImage(url: line.image, width: 56, height: 70),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(line.productName,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.w600)),
                if (variant.isNotEmpty)
                  Text(variant,
                      style: const TextStyle(
                          fontSize: 12, color: AppColors.textMuted)),
                Text('Qty: ${line.quantity}',
                    style: const TextStyle(
                        fontSize: 12, color: AppColors.textMuted)),
              ],
            ),
          ),
          Text(formatPrice(line.price * line.quantity),
              style: const TextStyle(fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}

class _StatusTimeline extends StatelessWidget {
  final OrderStatus status;
  const _StatusTimeline({required this.status});

  static const _flow = [
    OrderStatus.placed,
    OrderStatus.confirmed,
    OrderStatus.shipped,
    OrderStatus.delivered,
  ];

  @override
  Widget build(BuildContext context) {
    if (status == OrderStatus.cancelled) {
      return Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.danger.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Row(
          children: [
            Icon(Icons.cancel, color: AppColors.danger),
            SizedBox(width: 8),
            Text('This order was cancelled'),
          ],
        ),
      );
    }

    final currentIndex = _flow.indexOf(status);
    return Row(
      children: List.generate(_flow.length, (i) {
        final done = i <= currentIndex;
        final isLast = i == _flow.length - 1;
        return Expanded(
          child: Row(
            children: [
              Column(
                children: [
                  CircleAvatar(
                    radius: 12,
                    backgroundColor:
                        done ? AppColors.primary : const Color(0xFFE0E0E0),
                    child: Icon(
                      done ? Icons.check : Icons.circle,
                      size: 12,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
              if (!isLast)
                Expanded(
                  child: Container(
                    height: 3,
                    color: i < currentIndex
                        ? AppColors.primary
                        : const Color(0xFFE0E0E0),
                  ),
                ),
            ],
          ),
        );
      }),
    );
  }
}

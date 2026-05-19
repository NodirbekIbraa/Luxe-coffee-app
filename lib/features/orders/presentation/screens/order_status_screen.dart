import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../domain/entities/order_entity.dart';

class OrderStatusScreen extends StatelessWidget {
  final OrderEntity order;

  const OrderStatusScreen({super.key, required this.order});


  String _statusLabel(String status) {
    switch (status) {
      case 'pending': return 'Kutilmoqda';
      case 'processing': return 'Tayyorlanmoqda';
      case 'delivering': return 'Yetkazilmoqda';
      case 'completed': return 'Yakunlangan';
      default: return status;
    }
  }

  List<Map<String, dynamic>> get steps => [
    {
      'title': 'Order Confirmed',
      'desc': 'Your order has been placed',
      'icon': Icons.inventory_2_outlined,
      'done': true,
    },
    {
      'title': 'Order Processed',
      'desc': 'Barista is preparing your order',
      'icon': Icons.coffee_maker_outlined,
      'done': order.status == 'processing' ||
          order.status == 'delivering' ||
          order.status == 'completed',
    },
    {
      'title': 'On Delivery',
      'desc': 'Courier is on the way',
      'icon': Icons.delivery_dining,
      'done': order.status == 'delivering' ||
          order.status == 'completed',
    },
    {
      'title': 'Order Completed',
      'desc': 'Enjoy your coffee!',
      'icon': Icons.thumb_up_outlined,
      'done': order.status == 'completed',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Container(
            margin: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.border),
            ),
            child: const Icon(Icons.arrow_back,
                color: AppColors.white, size: 18),
          ),
        ),
        title: const Text('Order Status',
            style: TextStyle(
                color: AppColors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold)),
        actions: [
          Container(
            margin: const EdgeInsets.fromLTRB(0, 10, 16, 10),
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.border),
            ),
            child: Center(
              child: Text(
                  '#LXC-${order.id.toString().padLeft(4, '0')}',
                  style: const TextStyle(
                      color: AppColors.gold, fontSize: 12)),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Status card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.card,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                    color: AppColors.gold.withValues(alpha: 0.2)),
              ),
              child: Row(children: [
                Container(
                    width: 48, height: 48,
                    decoration: BoxDecoration(
                        color: AppColors.gold.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12)),
                    child: const Icon(Icons.delivery_dining,
                        color: AppColors.gold, size: 26)),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _statusLabel(order.status),
                        style: const TextStyle(
                            color: AppColors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 15),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        'Total: \$${order.total} • ${order.paymentMethod}',
                        style: const TextStyle(
                            color: AppColors.grey, fontSize: 12),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: AppColors.gold.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text('LIVE',
                      style: TextStyle(
                          color: AppColors.gold,
                          fontSize: 11,
                          fontWeight: FontWeight.bold)),
                ),
              ]),
            ),
            const SizedBox(height: 24),

            const Align(
              alignment: Alignment.centerLeft,
              child: Text('ORDER TIMELINE',
                  style: TextStyle(
                      color: AppColors.gold,
                      fontSize: 11,
                      letterSpacing: 2,
                      fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 16),

            ...steps.asMap().entries.map((entry) {
              final i = entry.key;
              final step = entry.value;
              final isLast = i == steps.length - 1;
              final done = step['done'] as bool;

              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(children: [
                    Container(
                      width: 44, height: 44,
                      decoration: BoxDecoration(
                        color: done ? AppColors.gold : AppColors.card,
                        shape: BoxShape.circle,
                        border: Border.all(
                            color: done
                                ? AppColors.gold
                                : AppColors.border,
                            width: 2),
                        boxShadow: done
                            ? [BoxShadow(
                            color: AppColors.gold.withValues(alpha: 0.3),
                            blurRadius: 12, spreadRadius: 2)]
                            : [],
                      ),
                      child: Icon(step['icon'] as IconData,
                          size: 20,
                          color: done
                              ? AppColors.black
                              : AppColors.darkGrey),
                    ),
                    if (!isLast)
                      Container(
                          width: 2, height: 55,
                          color: done
                              ? AppColors.gold.withValues(alpha: 0.4)
                              : AppColors.border),
                  ]),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 16),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppColors.card,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                            color: done
                                ? AppColors.gold.withValues(alpha: 0.2)
                                : AppColors.border),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(step['title'],
                              style: TextStyle(
                                  color: done
                                      ? AppColors.white
                                      : AppColors.darkGrey,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14)),
                          const SizedBox(height: 3),
                          Text(step['desc'],
                              style: const TextStyle(
                                  color: AppColors.darkGrey,
                                  fontSize: 11)),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            }),

            const SizedBox(height: 16),

            // Order items
            const Align(
              alignment: Alignment.centerLeft,
              child: Text('ORDER ITEMS',
                  style: TextStyle(
                      color: AppColors.gold,
                      fontSize: 11,
                      letterSpacing: 2,
                      fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 12),

            ...order.items.map((item) => Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.symmetric(
                  horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: AppColors.card,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.border),
              ),
              child: Row(
                mainAxisAlignment:
                MainAxisAlignment.spaceBetween,
                children: [
                  Row(children: [
                    const Icon(Icons.coffee,
                        color: AppColors.gold, size: 16),
                    const SizedBox(width: 8),
                    Text(item['name'] ?? '',
                        style: const TextStyle(
                            color: AppColors.white,
                            fontSize: 14)),
                  ]),
                  Text(
                      'x${item['count']} • \$${(item['price'] as int) * (item['count'] as int)}',
                      style: const TextStyle(
                          color: AppColors.gold,
                          fontWeight: FontWeight.bold,
                          fontSize: 13)),
                ],
              ),
            )),
          ],
        ),
      ),
    );
  }
}
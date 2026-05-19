import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../domain/entities/order_entity.dart';
import '../../../products/presentation/screens/home_screen.dart';
import 'order_status_screen.dart';

class OrderConfirmationScreen extends StatefulWidget {
  final OrderEntity order;

  const OrderConfirmationScreen({super.key, required this.order});

  @override
  State<OrderConfirmationScreen> createState() =>
      _OrderConfirmationScreenState();
}

class _OrderConfirmationScreenState extends State<OrderConfirmationScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _scaleAnim;
  late Animation<double> _fadeAnim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 800));
    _scaleAnim = Tween<double>(begin: 0, end: 1).animate(
        CurvedAnimation(parent: _ctrl, curve: Curves.elasticOut));
    _fadeAnim = Tween<double>(begin: 0, end: 1).animate(
        CurvedAnimation(
            parent: _ctrl,
            curve: const Interval(0.3, 1, curve: Curves.easeIn)));
    _ctrl.forward();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  String get orderNumber =>
      '#LXC-${widget.order.id.toString().padLeft(4, '0')}';

  Widget _statItem(String value, String label) {
    return Column(children: [
      Text(value,
          style: const TextStyle(
              color: AppColors.white,
              fontWeight: FontWeight.bold,
              fontSize: 16)),
      const SizedBox(height: 2),
      Text(label,
          style: const TextStyle(
              color: AppColors.darkGrey, fontSize: 11)),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          Positioned(top: -100, left: -100,
              child: Container(width: 300, height: 300,
                  decoration: BoxDecoration(shape: BoxShape.circle,
                      color: AppColors.gold.withValues(alpha:0.04)))),
          Positioned(bottom: -100, right: -100,
              child: Container(width: 350, height: 350,
                  decoration: BoxDecoration(shape: BoxShape.circle,
                      color: AppColors.gold.withValues(alpha:0.04)))),

          SafeArea(
            child: FadeTransition(
              opacity: _fadeAnim,
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ScaleTransition(
                      scale: _scaleAnim,
                      child: Container(
                        width: 120, height: 120,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.card,
                          border: Border.all(
                              color: AppColors.gold, width: 2),
                          boxShadow: [BoxShadow(
                              color: AppColors.gold.withValues(alpha:0.2),
                              blurRadius: 30, spreadRadius: 5)],
                        ),
                        child: const Icon(Icons.check,
                            color: AppColors.gold, size: 55),
                      ),
                    ),
                    const SizedBox(height: 28),

                    const Text('Order Placed!',
                        style: TextStyle(
                            color: AppColors.white,
                            fontSize: 28,
                            fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    const Text('Thank You For Your Order!',
                        style: TextStyle(
                            color: AppColors.gold, fontSize: 16)),
                    const SizedBox(height: 6),
                    const Text(
                        'We will call you shortly to confirm.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            color: AppColors.grey,
                            fontSize: 13, height: 1.5)),
                    const SizedBox(height: 32),

                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.card,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Column(children: [
                        const Text('ORDER ID',
                            style: TextStyle(
                                color: AppColors.darkGrey,
                                fontSize: 11, letterSpacing: 2)),
                        const SizedBox(height: 6),
                        Text(orderNumber,
                            style: const TextStyle(
                                color: AppColors.gold,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1)),
                        const SizedBox(height: 14),
                        const Divider(color: AppColors.border),
                        const SizedBox(height: 12),

                        Row(
                          mainAxisAlignment:
                          MainAxisAlignment.spaceAround,
                          children: [
                            _statItem(
                                '${widget.order.items.length}', 'Items'),
                            Container(
                                width: 1, height: 35,
                                color: AppColors.border),
                            _statItem(
                                '\$${widget.order.total}', 'Total'),
                            Container(
                                width: 1, height: 35,
                                color: AppColors.border),
                            _statItem('~30 min', 'Time'),
                          ],
                        ),
                        const SizedBox(height: 12),
                        const Divider(color: AppColors.border),
                        const SizedBox(height: 8),

                        Row(
                          mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('Payment',
                                style: TextStyle(
                                    color: AppColors.grey,
                                    fontSize: 13)),
                            Text(widget.order.paymentMethod,
                                style: const TextStyle(
                                    color: AppColors.white,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w500)),
                          ],
                        ),
                        const SizedBox(height: 8),

                        Row(
                          mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('Status',
                                style: TextStyle(
                                    color: AppColors.grey,
                                    fontSize: 13)),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: AppColors.gold.withValues(alpha:0.1),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Text('Pending',
                                  style: TextStyle(
                                      color: AppColors.gold,
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold)),
                            ),
                          ],
                        ),
                      ]),
                    ),
                    const SizedBox(height: 24),

                    SizedBox(
                      width: double.infinity, height: 54,
                      child: ElevatedButton(
                        onPressed: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (_) => OrderStatusScreen(
                                    order: widget.order))),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.gold,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14)),
                          elevation: 0,
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.delivery_dining,
                                color: AppColors.black, size: 22),
                            SizedBox(width: 10),
                            Text('TRACK YOUR ORDER',
                                style: TextStyle(
                                    color: AppColors.black,
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 1.5)),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),

                    SizedBox(
                      width: double.infinity, height: 54,
                      child: OutlinedButton(
                        onPressed: () => Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                                builder: (_) => const HomeScreen()),
                                (route) => false),
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: AppColors.border),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14)),
                        ),
                        child: const Text('Back to Home',
                            style: TextStyle(
                                color: AppColors.white, fontSize: 15)),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
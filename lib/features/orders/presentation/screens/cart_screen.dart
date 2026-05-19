import 'package:coffeeshop/injection_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/app_colors.dart';
import '../bloc/order_bloc.dart';
import '../bloc/order_event.dart';
import '../bloc/order_state.dart';
import 'order_confirmation_screen.dart';

class CartScreen extends StatelessWidget {
  final List<Map<String, dynamic>> cartItems;

  const CartScreen({super.key, required this.cartItems});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<OrderBloc>(),
      child: _CartView(cartItems: cartItems),
    );
  }
}

class _CartView extends StatefulWidget {
  final List<Map<String, dynamic>> cartItems;
  const _CartView({required this.cartItems});

  @override
  State<_CartView> createState() => _CartViewState();
}

class _CartViewState extends State<_CartView> {
  String selectedPayment = 'Apple Pay';
  bool showPaymentOptions = false;

  final List<Map<String, dynamic>> paymentMethods = [
    {'name': 'Apple Pay', 'icon': Icons.apple},
    {'name': 'VISA / MasterCard', 'icon': Icons.credit_card},
    {'name': 'Cash', 'icon': Icons.money},
  ];

  int get total => widget.cartItems.fold(
      0, (s, i) => s + (i['price'] as int) * (i['count'] as int));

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
        title: const Text('My Cart',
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
              child: Text('${widget.cartItems.length} items',
                  style: const TextStyle(
                      color: AppColors.gold, fontSize: 12)),
            ),
          ),
        ],
      ),
      body: BlocConsumer<OrderBloc, OrderState>(
        listener: (context, state) {
          if (state is OrderCreated) {
            widget.cartItems.clear();
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) =>
                    OrderConfirmationScreen(order: state.order),
              ),
            );
          } else if (state is OrderError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: AppColors.red,
                behavior: SnackBarBehavior.floating,
              ),
            );
          }
        },
        builder: (context, state) {
          return widget.cartItems.isEmpty
              ? Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.shopping_bag_outlined,
                    color: AppColors.darkGrey, size: 60),
                const SizedBox(height: 12),
                const Text('Cart bo\'sh',
                    style: TextStyle(
                        color: AppColors.grey, fontSize: 15)),
                const SizedBox(height: 6),
                const Text('Mahsulotlarni + bosib qo\'shing',
                    style: TextStyle(
                        color: AppColors.darkGrey, fontSize: 13)),
                const SizedBox(height: 20),
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 24, vertical: 12),
                    decoration: BoxDecoration(
                      color: AppColors.gold,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text('Mahsulotlarga qaytish',
                        style: TextStyle(
                            color: AppColors.black,
                            fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          )
              : SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('YOUR ORDER:',
                    style: TextStyle(
                        color: AppColors.gold,
                        fontSize: 11,
                        letterSpacing: 2,
                        fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),

                // Cart items
                ...widget.cartItems.asMap().entries.map((entry) {
                  final i = entry.key;
                  final item = entry.value;
                  return Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    decoration: BoxDecoration(
                      color: AppColors.card,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius:
                          const BorderRadius.horizontal(
                              left: Radius.circular(14)),
                          child: Image.network(
                            item['image'] ?? '',
                            width: 75, height: 75,
                            fit: BoxFit.cover,
                            errorBuilder: (c, e, s) => Container(
                              width: 75, height: 75,
                              color: AppColors.border,
                              child: const Icon(Icons.coffee,
                                  color: AppColors.gold, size: 28),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment:
                            CrossAxisAlignment.start,
                            children: [
                              Text(item['name'] ?? '',
                                  style: const TextStyle(
                                      color: AppColors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14)),
                              const SizedBox(height: 3),
                              Row(children: [
                                const Icon(Icons.star,
                                    color: AppColors.gold, size: 11),
                                const SizedBox(width: 3),
                                Text('${item['rating'] ?? 0}',
                                    style: const TextStyle(
                                        color: AppColors.grey,
                                        fontSize: 11)),
                              ]),
                              const SizedBox(height: 4),
                              Text('\$${item['price'] ?? 0}',
                                  style: const TextStyle(
                                      color: AppColors.gold,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14)),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(right: 12),
                          child: Row(children: [
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  if (item['count'] > 1) {
                                    widget.cartItems[i]['count']--;
                                  } else {
                                    widget.cartItems.removeAt(i);
                                  }
                                });
                              },
                              child: Container(
                                  width: 28, height: 28,
                                  decoration: BoxDecoration(
                                      color: AppColors.border,
                                      borderRadius:
                                      BorderRadius.circular(8)),
                                  child: const Icon(Icons.remove,
                                      size: 14,
                                      color: AppColors.grey)),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10),
                              child: Text('${item['count']}',
                                  style: const TextStyle(
                                      color: AppColors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14)),
                            ),
                            GestureDetector(
                              onTap: () => setState(() =>
                              widget.cartItems[i]['count']++),
                              child: Container(
                                  width: 28, height: 28,
                                  decoration: BoxDecoration(
                                      color: AppColors.gold,
                                      borderRadius:
                                      BorderRadius.circular(8)),
                                  child: const Icon(Icons.add,
                                      size: 14,
                                      color: AppColors.black)),
                            ),
                          ]),
                        ),
                      ],
                    ),
                  );
                }),

                const SizedBox(height: 16),

                // Manzil
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppColors.card,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Row(children: [
                    Container(
                        width: 36, height: 36,
                        decoration: BoxDecoration(
                            color: AppColors.gold.withValues(alpha: 0.1),
                            borderRadius:
                            BorderRadius.circular(10)),
                        child: const Icon(Icons.location_on,
                            color: AppColors.gold, size: 18)),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Delivery Address',
                              style: TextStyle(
                                  color: AppColors.grey,
                                  fontSize: 11)),
                          SizedBox(height: 2),
                          Text(
                              'Ukraine, Ivano-Frankivsk, Konovaltsya 132',
                              style: TextStyle(
                                  color: AppColors.white,
                                  fontSize: 13)),
                        ],
                      ),
                    ),
                    const Icon(Icons.edit_outlined,
                        color: AppColors.darkGrey, size: 18),
                  ]),
                ),

                const SizedBox(height: 16),

                // Payment
                const Text('PAYMENT METHOD',
                    style: TextStyle(
                        color: AppColors.gold,
                        fontSize: 11,
                        letterSpacing: 2,
                        fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),

                GestureDetector(
                  onTap: () => setState(
                          () => showPaymentOptions = !showPaymentOptions),
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppColors.card,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                          color: showPaymentOptions
                              ? AppColors.gold.withValues(alpha: 0.4)
                              : AppColors.border),
                    ),
                    child: Row(
                      mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,
                      children: [
                        Row(children: [
                          Icon(
                              paymentMethods.firstWhere((p) =>
                              p['name'] ==
                                  selectedPayment)['icon'] as IconData,
                              color: AppColors.gold, size: 20),
                          const SizedBox(width: 10),
                          Text(selectedPayment,
                              style: const TextStyle(
                                  color: AppColors.white,
                                  fontSize: 14)),
                        ]),
                        AnimatedRotation(
                            turns: showPaymentOptions ? 0.5 : 0,
                            duration:
                            const Duration(milliseconds: 200),
                            child: const Icon(
                                Icons.keyboard_arrow_down,
                                color: AppColors.grey)),
                      ],
                    ),
                  ),
                ),

                if (showPaymentOptions)
                  Container(
                    margin: const EdgeInsets.only(top: 4),
                    decoration: BoxDecoration(
                      color: AppColors.card,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Column(
                      children: paymentMethods
                          .map((method) => GestureDetector(
                        onTap: () => setState(() {
                          selectedPayment = method['name'];
                          showPaymentOptions = false;
                        }),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 12),
                          decoration: BoxDecoration(
                            color: selectedPayment ==
                                method['name']
                                ? AppColors.gold
                                .withValues(alpha:0.08)
                                : Colors.transparent,
                            borderRadius:
                            BorderRadius.circular(14),
                          ),
                          child: Row(children: [
                            Icon(
                                method['icon'] as IconData,
                                color: selectedPayment ==
                                    method['name']
                                    ? AppColors.gold
                                    : AppColors.darkGrey,
                                size: 20),
                            const SizedBox(width: 10),
                            Text(method['name'],
                                style: TextStyle(
                                    color: selectedPayment ==
                                        method['name']
                                        ? AppColors.gold
                                        : AppColors.white,
                                    fontSize: 14)),
                            const Spacer(),
                            if (selectedPayment ==
                                method['name'])
                              const Icon(Icons.check_circle,
                                  color: AppColors.gold,
                                  size: 16),
                          ]),
                        ),
                      ))
                          .toList(),
                    ),
                  ),

                const SizedBox(height: 20),

                // Total
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.card,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Column(children: [
                    Row(
                        mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Subtotal',
                              style: TextStyle(
                                  color: AppColors.grey,
                                  fontSize: 14)),
                          Text('\$$total',
                              style: const TextStyle(
                                  color: AppColors.white,
                                  fontSize: 14)),
                        ]),
                    const SizedBox(height: 8),
                    const Row(
                        mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Delivery',
                              style: TextStyle(
                                  color: AppColors.grey,
                                  fontSize: 14)),
                          Text('Free',
                              style: TextStyle(
                                  color: AppColors.gold,
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold)),
                        ]),
                    const Divider(
                        color: AppColors.border, height: 20),
                    Row(
                        mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('TOTAL',
                              style: TextStyle(
                                  color: AppColors.white,
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold)),
                          Text('\$$total',
                              style: const TextStyle(
                                  color: AppColors.gold,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold)),
                        ]),
                  ]),
                ),

                const SizedBox(height: 16),

                // Create Order
                SizedBox(
                  width: double.infinity, height: 56,
                  child: ElevatedButton(
                    onPressed: state is OrderLoading
                        ? null
                        : () {
                      if (widget.cartItems.isEmpty) {
                        ScaffoldMessenger.of(context)
                            .showSnackBar(
                          const SnackBar(
                            content: Text('Cart bo\'sh!'),
                            backgroundColor: AppColors.red,
                            behavior:
                            SnackBarBehavior.floating,
                          ),
                        );
                        return;
                      }
                      context.read<OrderBloc>().add(
                        CreateOrderEvent(
                          items: widget.cartItems
                              .map((i) => {
                            'name': i['name'],
                            'price': i['price'],
                            'count': i['count'],
                            'image': i['image'],
                          })
                              .toList(),
                          total: total,
                          paymentMethod: selectedPayment,
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.gold,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14)),
                      elevation: 0,
                    ),
                    child: state is OrderLoading
                        ? const SizedBox(
                        width: 24, height: 24,
                        child: CircularProgressIndicator(
                            color: AppColors.black,
                            strokeWidth: 2))
                        : const Row(
                      mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,
                      children: [
                        Text('CREATE ORDER',
                            style: TextStyle(
                                color: AppColors.black,
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1.5)),
                        Icon(Icons.arrow_forward,
                            color: AppColors.black),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
              ],
            ),
          );
        },
      ),
    );
  }
}
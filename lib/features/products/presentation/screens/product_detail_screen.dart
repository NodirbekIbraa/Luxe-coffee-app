import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/app_colors.dart';
import '../../domain/entities/product_entity.dart';
import '../../../favourites/presentation/bloc/favourite_bloc.dart';
import '../../../favourites/presentation/bloc/favourite_event.dart';
import '../../../favourites/presentation/bloc/favourite_state.dart';

class ProductDetailScreen extends StatefulWidget {
  final ProductEntity product;
  final List<Map<String, dynamic>> cartItems;

  const ProductDetailScreen({
    super.key,
    required this.product,
    required this.cartItems,
  });

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen>
    with SingleTickerProviderStateMixin {
  String selectedSize = 'Medium';
  int quantity = 1;
  late AnimationController _ctrl;
  late Animation<double> _fade;

  final Map<String, int> toppings = {
    'Caramel': 0,
    'Banana': 0,
    'Chocolate': 0,
    'Strawberry': 0,
  };

  int get toppingTotal =>
      toppings.values.fold(0, (s, c) => s + c);

  int get totalPrice =>
      widget.product.price * quantity + toppingTotal;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 400));
    _fade = Tween<double>(begin: 0, end: 1).animate(_ctrl);
    _ctrl.forward();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _addToCart() {
    final existing = widget.cartItems
        .indexWhere((i) => i['name'] == widget.product.name);
    if (existing >= 0) {
      widget.cartItems[existing]['count'] += quantity;
    } else {
      widget.cartItems.add({
        'name': widget.product.name,
        'price': widget.product.price,
        'rating': widget.product.rating,
        'image': widget.product.image,
        'category': widget.product.category,
        'count': quantity,
      });
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${widget.product.name} cartga qo\'shildi!'),
        backgroundColor: AppColors.gold,
        duration: const Duration(seconds: 1),
        behavior: SnackBarBehavior.floating,
      ),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: FadeTransition(
        opacity: _fade,
        child: Column(
          children: [
            // Rasm
            Stack(children: [
              Image.network(
                widget.product.image,
                height: 320,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (c, e, s) => Container(
                  height: 320,
                  color: AppColors.card,
                  child: const Icon(Icons.coffee,
                      color: AppColors.gold, size: 100),
                ),
              ),
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        AppColors.background.withValues(alpha:0.85)
                      ],
                      stops: const [0.4, 1.0],
                    ),
                  ),
                ),
              ),
              // Orqaga
              Positioned(top: 50, left: 16,
                  child: GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      width: 40, height: 40,
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha:0.5),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: const Icon(Icons.arrow_back,
                          color: AppColors.white, size: 20),
                    ),
                  )),
              // Favourite
              Positioned(top: 50, right: 16,
                  child: BlocBuilder<FavouriteBloc, FavouriteState>(
                    builder: (context, state) {
                      final isFav = state is FavouriteLoaded &&
                          state.favourites.any(
                                  (f) => f.productName == widget.product.name);
                      return GestureDetector(
                        onTap: () =>
                            context.read<FavouriteBloc>().add(
                              ToggleFavouriteEvent(
                                productName: widget.product.name,
                                productPrice: widget.product.price,
                                productRating: widget.product.rating,
                                productImage: widget.product.image,
                                productCategory: widget.product.category,
                              ),
                            ),
                        child: Container(
                          width: 40, height: 40,
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha:0.5),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                                color: isFav
                                    ? AppColors.gold
                                    : AppColors.border),
                          ),
                          child: Icon(
                              isFav ? Icons.favorite : Icons.favorite_border,
                              color:
                              isFav ? AppColors.gold : AppColors.white,
                              size: 20),
                        ),
                      );
                    },
                  )),
              // Nom + rating + qty
              Positioned(bottom: 20, left: 20, right: 20,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(widget.product.name,
                              style: const TextStyle(
                                  color: AppColors.white,
                                  fontSize: 26,
                                  fontWeight: FontWeight.bold)),
                          const SizedBox(height: 4),
                          Row(children: [
                            const Icon(Icons.star,
                                color: AppColors.gold, size: 15),
                            const SizedBox(width: 4),
                            Text('${widget.product.rating}',
                                style: const TextStyle(
                                    color: AppColors.white, fontSize: 14)),
                            const SizedBox(width: 6),
                            const Text('(128 reviews)',
                                style: TextStyle(
                                    color: AppColors.grey, fontSize: 12)),
                          ]),
                        ],
                      ),
                      // Quantity
                      Container(
                        decoration: BoxDecoration(
                          color: AppColors.card.withValues(alpha:0.9),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Row(children: [
                          GestureDetector(
                              onTap: () {
                                if (quantity > 1) {
                                  setState(() => quantity--);
                                }
                              },
                              child: const SizedBox(
                                  width: 36, height: 36,
                                  child: Icon(Icons.remove,
                                      color: AppColors.grey, size: 16))),
                          Text('$quantity',
                              style: const TextStyle(
                                  color: AppColors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14)),
                          GestureDetector(
                              onTap: () => setState(() => quantity++),
                              child: const SizedBox(
                                  width: 36, height: 36,
                                  child: Icon(Icons.add,
                                      color: AppColors.gold, size: 16))),
                        ]),
                      ),
                    ],
                  )),
            ]),

            // Kontent
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Size
                    const Text('SIZE',
                        style: TextStyle(
                            color: AppColors.gold,
                            fontSize: 11,
                            letterSpacing: 2,
                            fontWeight: FontWeight.bold)),
                    const SizedBox(height: 10),
                    Row(
                      children: ['Small', 'Medium', 'Large'].map((size) {
                        final sel = selectedSize == size;
                        return GestureDetector(
                          onTap: () =>
                              setState(() => selectedSize = size),
                          child: Container(
                            margin: const EdgeInsets.only(right: 10),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 17.9, vertical: 10),
                            decoration: BoxDecoration(
                              color: sel ? AppColors.gold : AppColors.card,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                  color: sel
                                      ? AppColors.gold
                                      : AppColors.border),
                            ),
                            child: Text(size,
                                style: TextStyle(
                                    color: sel
                                        ? AppColors.black
                                        : AppColors.grey,
                                    fontWeight: sel
                                        ? FontWeight.bold
                                        : FontWeight.normal,
                                    fontSize: 13)),
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 20),

                    // About
                    const Text('ABOUT',
                        style: TextStyle(
                            color: AppColors.gold,
                            fontSize: 11,
                            letterSpacing: 2,
                            fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    const Text(
                      'A rich and aromatic blend crafted from the finest beans. Each cup delivers a perfect balance of flavor and aroma, carefully prepared by our expert baristas.',
                      style: TextStyle(
                          color: AppColors.grey, fontSize: 13, height: 1.6),
                    ),
                    const SizedBox(height: 20),

                    // Toppings
                    const Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('TOPPINGS',
                              style: TextStyle(
                                  color: AppColors.gold,
                                  fontSize: 11,
                                  letterSpacing: 2,
                                  fontWeight: FontWeight.bold)),
                          Text('+\$1 each',
                              style: TextStyle(
                                  color: AppColors.grey, fontSize: 12)),
                        ]),
                    const SizedBox(height: 10),

                    ...toppings.entries.map((entry) => Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 10),
                      decoration: BoxDecoration(
                        color: AppColors.card,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: entry.value > 0
                              ? AppColors.gold.withValues(alpha:0.4)
                              : AppColors.border,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                        children: [
                          Row(children: [
                            Icon(Icons.circle,
                                size: 8,
                                color: entry.value > 0
                                    ? AppColors.gold
                                    : const Color(0xFF333333)),
                            const SizedBox(width: 10),
                            Text(entry.key,
                                style: TextStyle(
                                    color: entry.value > 0
                                        ? AppColors.white
                                        : AppColors.grey,
                                    fontSize: 14)),
                          ]),
                          Row(children: [
                            GestureDetector(
                                onTap: () {
                                  if (entry.value > 0) {
                                    setState(() => toppings[entry.key] =
                                        entry.value - 1);
                                  }
                                },
                                child: Container(
                                    width: 28, height: 28,
                                    decoration: BoxDecoration(
                                        color: AppColors.border,
                                        borderRadius:
                                        BorderRadius.circular(8)),
                                    child: const Icon(Icons.remove,
                                        size: 14,
                                        color: AppColors.grey))),
                            Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 12),
                                child: Text('${entry.value}',
                                    style: const TextStyle(
                                        color: AppColors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14))),
                            GestureDetector(
                                onTap: () => setState(() =>
                                toppings[entry.key] = entry.value + 1),
                                child: Container(
                                    width: 28, height: 28,
                                    decoration: BoxDecoration(
                                        color: AppColors.gold,
                                        borderRadius:
                                        BorderRadius.circular(8)),
                                    child: const Icon(Icons.add,
                                        size: 14,
                                        color: AppColors.black))),
                          ]),
                        ],
                      ),
                    )),
                  ],
                ),
              ),
            ),

            // Add to Cart
            Container(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
              decoration: const BoxDecoration(
                color: Color(0xFF111111),
                border: Border(top: BorderSide(color: AppColors.border)),
              ),
              child: SizedBox(
                width: double.infinity, height: 56,
                child: ElevatedButton(
                  onPressed: _addToCart,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.gold,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14)),
                    elevation: 0,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('ADD TO CART',
                          style: TextStyle(
                              color: AppColors.black,
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1.5)),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha:0.15),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text('\$$totalPrice',
                            style: const TextStyle(
                                color: AppColors.black,
                                fontSize: 15,
                                fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
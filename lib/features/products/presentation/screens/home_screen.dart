import 'package:coffeeshop/injection_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/app_colors.dart';
import '../../domain/entities/product_entity.dart';
import '../bloc/product_bloc.dart';
import '../bloc/product_event.dart';
import '../bloc/product_state.dart';
import '../../../favourites/presentation/bloc/favourite_bloc.dart';
import '../../../favourites/presentation/bloc/favourite_event.dart';
import '../../../favourites/presentation/bloc/favourite_state.dart';
import '../../../favourites/presentation/screens/favourite_screen.dart';
import '../../../orders/presentation/screens/cart_screen.dart';
import '../../../profile/presentation/screens/profile_screen.dart';
import 'product_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => sl<ProductBloc>()..add(GetProductsEvent()),
        ),
        BlocProvider(
          create: (_) => sl<FavouriteBloc>()
            ..add(GetFavouritesEvent()),
        ),
      ],
      child: const _HomeView(),
    );
  }
}

class _HomeView extends StatefulWidget {
  const _HomeView();

  @override
  State<_HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<_HomeView> {
  int _currentIndex = 0;
  final TextEditingController _searchController = TextEditingController();

  // Cart items — global
  static final List<Map<String, dynamic>> cartItems = [];

  final List<String> categories = [
    'All', 'Coffee', 'Desserts', 'Alcohol', 'Breakfast'
  ];

  String get greeting {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good Morning ☕';
    if (hour < 17) return 'Good Afternoon ☕';
    return 'Good Evening ☕';
  }

  void _addToCart(ProductEntity product) {
    final existing = cartItems.indexWhere(
            (i) => i['name'] == product.name);
    if (existing >= 0) {
      setState(() => cartItems[existing]['count']++);
    } else {
      setState(() => cartItems.add({
        'name': product.name,
        'price': product.price,
        'rating': product.rating,
        'image': product.image,
        'category': product.category,
        'count': 1,
      }));
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${product.name} cartga qo\'shildi'),
        backgroundColor: AppColors.gold,
        duration: const Duration(seconds: 1),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  int get cartCount =>
      cartItems.fold(0, (sum, i) => sum + (i['count'] as int));

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(children: [
                        Icon(Icons.location_on,
                            color: AppColors.gold, size: 14),
                        SizedBox(width: 4),
                        Text('Toshkent, Uzbekistan',
                            style: TextStyle(
                                color: AppColors.grey, fontSize: 12)),
                      ]),
                      const SizedBox(height: 2),
                      Text(greeting,
                          style: const TextStyle(
                              color: AppColors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold)),
                    ],
                  ),
                  Row(children: [
                    Container(
                      width: 42, height: 42,
                      decoration: BoxDecoration(
                        color: AppColors.card,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: const Icon(Icons.notifications_outlined,
                          color: AppColors.gold, size: 20),
                    ),
                    const SizedBox(width: 10),
                    GestureDetector(
                      onTap: () => Navigator.push(context,
                          MaterialPageRoute(
                              builder: (_) => const ProfileScreen())),
                      child: Container(
                        width: 42, height: 42,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                              color: AppColors.gold, width: 1.5),
                        ),
                        child: ClipOval(
                          child: Container(
                            color: AppColors.card,
                            child: const Icon(Icons.person,
                                color: AppColors.gold, size: 22),
                          ),
                        ),
                      ),
                    ),
                  ]),
                ],
              ),
            ),
            const SizedBox(height: 14),

            // Search
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.card,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppColors.border),
                ),
                child: TextField(
                  controller: _searchController,
                  style: const TextStyle(color: AppColors.white),
                  onChanged: (val) => context
                      .read<ProductBloc>()
                      .add(SearchProductsEvent(val)),
                  decoration: InputDecoration(
                    hintText: 'Search your coffee...',
                    hintStyle: const TextStyle(
                        color: Color(0xFF3A3A3A), fontSize: 14),
                    prefixIcon: const Icon(Icons.search,
                        color: AppColors.gold, size: 22),
                    suffixIcon: _searchController.text.isNotEmpty
                        ? IconButton(
                        icon: const Icon(Icons.close,
                            color: AppColors.darkGrey, size: 18),
                        onPressed: () {
                          _searchController.clear();
                          context
                              .read<ProductBloc>()
                              .add(SearchProductsEvent(''));
                        })
                        : const Icon(Icons.tune,
                        color: AppColors.darkGrey, size: 20),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 14),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 14),

            // Banner
            BlocBuilder<ProductBloc, ProductState>(
              builder: (context, state) {
                if (state is ProductLoaded &&
                    (state).searchQuery.isEmpty) {
                  return Column(children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Container(
                        height: 100,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          gradient: const LinearGradient(
                            colors: [
                              Color(0xFF2A1F00),
                              Color(0xFF1A1200)
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          border: Border.all(
                              color: AppColors.gold.withValues(alpha: 0.25)),
                        ),
                        child: Stack(children: [
                          Positioned(right: -20, top: -20,
                              child: Container(
                                  width: 100, height: 100,
                                  decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: AppColors.gold
                                          .withValues(alpha: 0.08)))),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 10),
                            child: Row(children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                  CrossAxisAlignment.start,
                                  mainAxisAlignment:
                                  MainAxisAlignment.center,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Text('Buy 2 Get 1 Free!',
                                        style: TextStyle(
                                            color: AppColors.gold,
                                            fontSize: 16,
                                            fontWeight:
                                            FontWeight.bold)),
                                    const SizedBox(height: 2),
                                    const Text(
                                        'Only today for premium members',
                                        style: TextStyle(
                                            color: AppColors.grey,
                                            fontSize: 11)),
                                    const SizedBox(height: 6),
                                    Container(
                                      padding: const EdgeInsets
                                          .symmetric(
                                          horizontal: 12, vertical: 4),
                                      decoration: BoxDecoration(
                                          color: AppColors.gold,
                                          borderRadius:
                                          BorderRadius.circular(20)),
                                      child: const Text('Claim Now',
                                          style: TextStyle(
                                              color: AppColors.black,
                                              fontSize: 10,
                                              fontWeight:
                                              FontWeight.bold)),
                                    ),
                                  ],
                                ),
                              ),
                              const Icon(Icons.coffee,
                                  color: AppColors.gold, size: 45),
                            ]),
                          ),
                        ]),
                      ),
                    ),
                    const SizedBox(height: 14),
                  ]);
                }
                return const SizedBox.shrink();
              },
            ),

            // Categories
            BlocBuilder<ProductBloc, ProductState>(
              builder: (context, state) {
                final selectedCategory = state is ProductLoaded
                    ? state.selectedCategory
                    : 'All';
                return SizedBox(
                  height: 34,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    itemCount: categories.length,
                    itemBuilder: (context, i) {
                      final cat = categories[i];
                      final sel = selectedCategory == cat;
                      return GestureDetector(
                        onTap: () => context
                            .read<ProductBloc>()
                            .add(FilterProductsEvent(cat)),
                        child: Container(
                          margin: const EdgeInsets.only(right: 8),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 6),
                          decoration: BoxDecoration(
                            color: sel ? AppColors.gold : AppColors.card,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                                color: sel
                                    ? AppColors.gold
                                    : AppColors.border),
                          ),
                          child: Text(cat,
                              style: TextStyle(
                                  color: sel
                                      ? AppColors.black
                                      : AppColors.grey,
                                  fontSize: 12,
                                  fontWeight: sel
                                      ? FontWeight.bold
                                      : FontWeight.normal)),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
            const SizedBox(height: 12),

            // Products
            Expanded(
              child: BlocBuilder<ProductBloc, ProductState>(
                builder: (context, state) {
                  if (state is ProductLoading) {
                    return const Center(
                      child: CircularProgressIndicator(
                          color: AppColors.gold),
                    );
                  }

                  if (state is ProductError) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.error_outline,
                              color: AppColors.grey, size: 50),
                          const SizedBox(height: 12),
                          Text(state.message,
                              style: const TextStyle(
                                  color: AppColors.grey)),
                          const SizedBox(height: 12),
                          GestureDetector(
                            onTap: () => context
                                .read<ProductBloc>()
                                .add(GetProductsEvent()),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 20, vertical: 10),
                              decoration: BoxDecoration(
                                color: AppColors.gold,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: const Text('Qayta yuklash',
                                  style: TextStyle(
                                      color: AppColors.black,
                                      fontWeight: FontWeight.bold)),
                            ),
                          ),
                        ],
                      ),
                    );
                  }

                  if (state is ProductLoaded) {
                    if (state.filteredProducts.isEmpty) {
                      return const Center(
                        child: Text('Mahsulotlar topilmadi',
                            style: TextStyle(
                                color: AppColors.grey, fontSize: 15)),
                      );
                    }

                    return BlocBuilder<FavouriteBloc, FavouriteState>(
                      builder: (context, favState) {
                        final favNames = favState is FavouriteLoaded
                            ? favState.favourites
                            .map((f) => f.productName)
                            .toSet()
                            : <String>{};

                        return RefreshIndicator(
                          color: AppColors.gold,
                          backgroundColor: AppColors.card,
                          onRefresh: () async => context
                              .read<ProductBloc>()
                              .add(GetProductsEvent()),
                          child: GridView.builder(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 20),
                            gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              childAspectRatio: 0.58,
                              crossAxisSpacing: 12,
                              mainAxisSpacing: 12,
                            ),
                            itemCount: state.filteredProducts.length,
                            itemBuilder: (context, i) {
                              final p = state.filteredProducts[i];
                              final isFav = favNames.contains(p.name);

                              return GestureDetector(
                                onTap: () => Navigator.push(
                                    context,
                                    PageRouteBuilder(
                                      pageBuilder: (_, __, ___) =>
                                          ProductDetailScreen(
                                              product: p,
                                              cartItems: cartItems),
                                      transitionsBuilder:
                                          (_, anim, __, child) =>
                                          FadeTransition(
                                              opacity: anim,
                                              child: child),
                                      transitionDuration: const Duration(
                                          milliseconds: 400),
                                    )),
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: AppColors.card,
                                    borderRadius:
                                    BorderRadius.circular(16),
                                    border: Border.all(
                                        color: AppColors.border),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [
                                      Stack(children: [
                                        ClipRRect(
                                          borderRadius:
                                          const BorderRadius.vertical(
                                              top: Radius.circular(
                                                  16)),
                                          child: Image.network(
                                            p.image,
                                            height: 120,
                                            width: double.infinity,
                                            fit: BoxFit.cover,
                                            errorBuilder: (c, e, s) =>
                                                Container(
                                                  height: 120,
                                                  color: const Color(
                                                      0xFF2A1F00),
                                                  child: const Icon(
                                                      Icons.coffee,
                                                      color: AppColors.gold,
                                                      size: 40),
                                                ),
                                          ),
                                        ),
                                        if (p.tag.isNotEmpty)
                                          Positioned(
                                              top: 8, left: 8,
                                              child: Container(
                                                padding: const EdgeInsets
                                                    .symmetric(
                                                    horizontal: 7,
                                                    vertical: 3),
                                                decoration: BoxDecoration(
                                                    color: AppColors.gold,
                                                    borderRadius:
                                                    BorderRadius
                                                        .circular(6)),
                                                child: Text(p.tag,
                                                    style: const TextStyle(
                                                        color:
                                                        AppColors.black,
                                                        fontSize: 9,
                                                        fontWeight:
                                                        FontWeight
                                                            .bold)),
                                              )),
                                        Positioned(
                                            top: 8, right: 8,
                                            child: GestureDetector(
                                              onTap: () => context
                                                  .read<FavouriteBloc>()
                                                  .add(ToggleFavouriteEvent(
                                                productName: p.name,
                                                productPrice: p.price,
                                                productRating:
                                                p.rating,
                                                productImage: p.image,
                                                productCategory:
                                                p.category,
                                              )),
                                              child: Container(
                                                  width: 28, height: 28,
                                                  decoration: BoxDecoration(
                                                      color: Colors.black
                                                          .withValues(alpha: 0.5),
                                                      shape:
                                                      BoxShape.circle),
                                                  child: Icon(
                                                      isFav
                                                          ? Icons.favorite
                                                          : Icons
                                                          .favorite_border,
                                                      color: isFav
                                                          ? AppColors.gold
                                                          : AppColors.white,
                                                      size: 14)),
                                            )),
                                      ]),
                                      Padding(
                                        padding: const EdgeInsets.all(8),
                                        child: Column(
                                          crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Text(p.name,
                                                maxLines: 1,
                                                overflow:
                                                TextOverflow.ellipsis,
                                                style: const TextStyle(
                                                    color: AppColors.white,
                                                    fontWeight:
                                                    FontWeight.bold,
                                                    fontSize: 13)),
                                            const SizedBox(height: 3),
                                            Row(children: [
                                              const Icon(Icons.star,
                                                  color: AppColors.gold,
                                                  size: 11),
                                              const SizedBox(width: 3),
                                              Text('${p.rating}',
                                                  style: const TextStyle(
                                                      color: AppColors.grey,
                                                      fontSize: 11)),
                                            ]),
                                            const SizedBox(height: 6),
                                            Row(
                                              mainAxisAlignment:
                                              MainAxisAlignment
                                                  .spaceBetween,
                                              children: [
                                                Text('\$${p.price}',
                                                    style: const TextStyle(
                                                        color: AppColors.gold,
                                                        fontWeight:
                                                        FontWeight.bold,
                                                        fontSize: 14)),
                                                GestureDetector(
                                                  onTap: () =>
                                                      _addToCart(p),
                                                  child: Container(
                                                      width: 26,
                                                      height: 26,
                                                      decoration: BoxDecoration(
                                                          color:
                                                          AppColors.gold,
                                                          borderRadius:
                                                          BorderRadius
                                                              .circular(
                                                              8)),
                                                      child: const Icon(
                                                          Icons.add,
                                                          color:
                                                          AppColors.black,
                                                          size: 16)),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        );
                      },
                    );
                  }

                  return const SizedBox.shrink();
                },
              ),
            ),
          ],
        ),
      ),

      // Bottom Nav
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Color(0xFF111111),
          border: Border(top: BorderSide(color: AppColors.border)),
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          backgroundColor: Colors.transparent,
          selectedItemColor: AppColors.gold,
          unselectedItemColor: AppColors.darkGrey,
          elevation: 0,
          type: BottomNavigationBarType.fixed,
          onTap: (index) {
            setState(() => _currentIndex = index);
            if (index == 1) {
              Navigator.push(context,
                  MaterialPageRoute(
                      builder: (_) => const FavouriteScreen()));
            }
            if (index == 2) {
              Navigator.push(context,
                  MaterialPageRoute(
                      builder: (_) => CartScreen(cartItems: cartItems)));
            }
            if (index == 3) {
              Navigator.push(context,
                  MaterialPageRoute(
                      builder: (_) => const ProfileScreen()));
            }
          },
          items: [
            const BottomNavigationBarItem(
                icon: Icon(Icons.home_outlined),
                activeIcon: Icon(Icons.home),
                label: 'Home'),
            BottomNavigationBarItem(
                icon: Stack(children: [
                  const Icon(Icons.favorite_outline),
                  BlocBuilder<FavouriteBloc, FavouriteState>(
                    builder: (context, state) {
                      if (state is FavouriteLoaded &&
                          state.favourites.isNotEmpty) {
                        return Positioned(
                            right: 0, top: 0,
                            child: Container(
                                width: 8, height: 8,
                                decoration: const BoxDecoration(
                                    color: AppColors.gold,
                                    shape: BoxShape.circle)));
                      }
                      return const SizedBox.shrink();
                    },
                  ),
                ]),
                activeIcon: const Icon(Icons.favorite),
                label: 'Saved'),
            BottomNavigationBarItem(
                icon: Stack(children: [
                  const Icon(Icons.shopping_bag_outlined),
                  if (cartCount > 0)
                    Positioned(
                        right: 0, top: 0,
                        child: Container(
                            padding: const EdgeInsets.all(2),
                            decoration: const BoxDecoration(
                                color: AppColors.gold,
                                shape: BoxShape.circle),
                            child: Text('$cartCount',
                                style: const TextStyle(
                                    color: AppColors.black,
                                    fontSize: 8,
                                    fontWeight: FontWeight.bold)))),
                ]),
                activeIcon: const Icon(Icons.shopping_bag),
                label: 'Cart'),
            const BottomNavigationBarItem(
                icon: Icon(Icons.person_outline),
                activeIcon: Icon(Icons.person),
                label: 'Profile'),
          ],
        ),
      ),
    );
  }
}
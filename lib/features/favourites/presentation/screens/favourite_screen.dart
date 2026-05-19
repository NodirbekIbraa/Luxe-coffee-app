import 'package:coffeeshop/injection_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/app_colors.dart';
import '../../domain/entities/favourite_entity.dart';
import '../bloc/favourite_bloc.dart';
import '../bloc/favourite_event.dart';
import '../bloc/favourite_state.dart';

class FavouriteScreen extends StatelessWidget {
  const FavouriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<FavouriteBloc>()..add(GetFavouritesEvent()),
      child: const _FavouriteView(),
    );
  }
}

class _FavouriteView extends StatefulWidget {
  const _FavouriteView();

  @override
  State<_FavouriteView> createState() => _FavouriteViewState();
}

class _FavouriteViewState extends State<_FavouriteView> {
  String _searchQuery = '';
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<FavouriteEntity> _filtered(List<FavouriteEntity> favs) {
    if (_searchQuery.isEmpty) return favs;
    return favs
        .where((f) => f.productName
        .toLowerCase()
        .contains(_searchQuery.toLowerCase()))
        .toList();
  }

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
        title: const Text('Saved Items',
            style: TextStyle(
                color: AppColors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold)),
        actions: [
          BlocBuilder<FavouriteBloc, FavouriteState>(
            builder: (context, state) {
              final count =
              state is FavouriteLoaded ? state.favourites.length : 0;
              return Container(
                margin: const EdgeInsets.fromLTRB(0, 10, 16, 10),
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: AppColors.card,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: AppColors.border),
                ),
                child: Center(
                  child: Text('$count items',
                      style: const TextStyle(
                          color: AppColors.gold, fontSize: 12)),
                ),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Search
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.card,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.border),
              ),
              child: TextField(
                controller: _searchController,
                style: const TextStyle(color: AppColors.white),
                onChanged: (val) =>
                    setState(() => _searchQuery = val),
                decoration: InputDecoration(
                  hintText: 'Search saved items...',
                  hintStyle: const TextStyle(
                      color: Color(0xFF3A3A3A), fontSize: 14),
                  prefixIcon: const Icon(Icons.search,
                      color: AppColors.gold, size: 20),
                  suffixIcon: _searchQuery.isNotEmpty
                      ? IconButton(
                      icon: const Icon(Icons.close,
                          color: AppColors.darkGrey, size: 18),
                      onPressed: () {
                        _searchController.clear();
                        setState(() => _searchQuery = '');
                      })
                      : null,
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 13),
                ),
              ),
            ),
          ),

          Expanded(
            child: BlocBuilder<FavouriteBloc, FavouriteState>(
              builder: (context, state) {
                if (state is FavouriteLoading) {
                  return const Center(
                    child: CircularProgressIndicator(
                        color: AppColors.gold),
                  );
                }

                if (state is FavouriteLoaded) {
                  final filtered = _filtered(state.favourites);

                  if (state.favourites.isEmpty) {
                    return const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.favorite_border,
                              color: AppColors.darkGrey, size: 60),
                          SizedBox(height: 12),
                          Text('Saqlangan mahsulotlar yo\'q',
                              style: TextStyle(
                                  color: AppColors.grey, fontSize: 15)),
                          SizedBox(height: 6),
                          Text('Mahsulotlarni ❤ bosib saqlang',
                              style: TextStyle(
                                  color: AppColors.darkGrey,
                                  fontSize: 13)),
                        ],
                      ),
                    );
                  }

                  if (filtered.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.search_off,
                              color: AppColors.darkGrey, size: 60),
                          const SizedBox(height: 12),
                          Text('"$_searchQuery" topilmadi',
                              style: const TextStyle(
                                  color: AppColors.grey, fontSize: 15)),
                        ],
                      ),
                    );
                  }

                  return RefreshIndicator(
                    color: AppColors.gold,
                    backgroundColor: AppColors.card,
                    onRefresh: () async => context
                        .read<FavouriteBloc>()
                        .add(GetFavouritesEvent()),
                    child: ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: filtered.length,
                      itemBuilder: (context, i) {
                        final item = filtered[i];
                        return Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          decoration: BoxDecoration(
                            color: AppColors.card,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: AppColors.border),
                          ),
                          child: Row(
                            children: [
                              ClipRRect(
                                borderRadius:
                                const BorderRadius.horizontal(
                                    left: Radius.circular(16)),
                                child: Image.network(
                                  item.productImage,
                                  width: 90, height: 90,
                                  fit: BoxFit.cover,
                                  errorBuilder: (c, e, s) => Container(
                                    width: 90, height: 90,
                                    color: AppColors.border,
                                    child: const Icon(Icons.coffee,
                                        color: AppColors.gold, size: 35),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                  CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                      children: [
                                        Expanded(
                                          child: Text(
                                            item.productName,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: const TextStyle(
                                                color: AppColors.white,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 15),
                                          ),
                                        ),
                                        Container(
                                          margin: const EdgeInsets.only(
                                              right: 12),
                                          padding:
                                          const EdgeInsets.symmetric(
                                              horizontal: 8,
                                              vertical: 3),
                                          decoration: BoxDecoration(
                                            color: AppColors.border,
                                            borderRadius:
                                            BorderRadius.circular(6),
                                          ),
                                          child: Text(
                                            item.productCategory,
                                            style: const TextStyle(
                                                color: AppColors.grey,
                                                fontSize: 10),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 5),
                                    Row(children: [
                                      const Icon(Icons.star,
                                          color: AppColors.gold, size: 13),
                                      const SizedBox(width: 3),
                                      Text('${item.productRating}',
                                          style: const TextStyle(
                                              color: AppColors.grey,
                                              fontSize: 12)),
                                    ]),
                                    const SizedBox(height: 8),
                                    Row(
                                      mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text('\$${item.productPrice}',
                                            style: const TextStyle(
                                                color: AppColors.gold,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 16)),
                                        Row(children: [
                                          // O'chirish
                                          GestureDetector(
                                            onTap: () =>
                                                context
                                                    .read<FavouriteBloc>()
                                                    .add(ToggleFavouriteEvent(
                                                  productName:
                                                  item.productName,
                                                  productPrice:
                                                  item.productPrice,
                                                  productRating:
                                                  item.productRating,
                                                  productImage:
                                                  item.productImage,
                                                  productCategory:
                                                  item.productCategory,
                                                )),
                                            child: Container(
                                              width: 32, height: 32,
                                              margin: const EdgeInsets.only(
                                                  right: 8),
                                              decoration: BoxDecoration(
                                                color:
                                                const Color(0xFF2A1A1A),
                                                borderRadius:
                                                BorderRadius.circular(8),
                                                border: Border.all(
                                                    color: AppColors.red
                                                        .withValues(alpha: 0.3)),
                                              ),
                                              child: const Icon(
                                                  Icons.delete_outline,
                                                  color: AppColors.red,
                                                  size: 16),
                                            ),
                                          ),
                                          // Cart
                                          Container(
                                            width: 32, height: 32,
                                            margin: const EdgeInsets.only(
                                                right: 12),
                                            decoration: BoxDecoration(
                                              color: AppColors.gold,
                                              borderRadius:
                                              BorderRadius.circular(8),
                                            ),
                                            child: const Icon(Icons.add,
                                                color: AppColors.black,
                                                size: 16),
                                          ),
                                        ]),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  );
                }

                return const SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
    );
  }
}
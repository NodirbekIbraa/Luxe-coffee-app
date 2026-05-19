import 'package:supabase_flutter/supabase_flutter.dart';
import '../../domain/entities/favourite_entity.dart';

abstract class FavouriteRemoteDataSource {
  Future<List<FavouriteEntity>> getFavourites();
  Future<void> toggleFavourite({
    required String productName,
    required int productPrice,
    required double productRating,
    required String productImage,
    required String productCategory,
  });
}

class FavouriteRemoteDataSourceImpl implements FavouriteRemoteDataSource {
  final SupabaseClient client;
  FavouriteRemoteDataSourceImpl(this.client);

  @override
  Future<List<FavouriteEntity>> getFavourites() async {
    final userId = client.auth.currentUser?.id;
    if (userId == null) return [];

    final data = await client
        .from('favourites')
        .select()
        .eq('user_id', userId)
        .order('created_at', ascending: false);

    return (data as List)
        .map((item) => FavouriteEntity(
      id: item['id'],
      userId: item['user_id'],
      productName: item['product_name'] ?? '',
      productPrice: item['product_price'] ?? 0,
      productRating:
      (item['product_rating'] as num).toDouble(),
      productImage: item['product_image'] ?? '',
      productCategory: item['product_category'] ?? '',
    ))
        .toList();
  }

  @override
  Future<void> toggleFavourite({
    required String productName,
    required int productPrice,
    required double productRating,
    required String productImage,
    required String productCategory,
  }) async {
    final userId = client.auth.currentUser?.id;
    if (userId == null) return;

    final existing = await client
        .from('favourites')
        .select()
        .eq('user_id', userId)
        .eq('product_name', productName);

    if ((existing as List).isNotEmpty) {
      await client
          .from('favourites')
          .delete()
          .eq('user_id', userId)
          .eq('product_name', productName);
    } else {
      await client.from('favourites').insert({
        'user_id': userId,
        'product_name': productName,
        'product_price': productPrice,
        'product_rating': productRating,
        'product_image': productImage,
        'product_category': productCategory,
      });
    }
  }
}
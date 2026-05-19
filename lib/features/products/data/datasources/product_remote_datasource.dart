import 'package:supabase_flutter/supabase_flutter.dart';
import '../../domain/entities/product_entity.dart';

abstract class ProductRemoteDataSource {
  Future<List<ProductEntity>> getProducts();
}

class ProductRemoteDataSourceImpl implements ProductRemoteDataSource {
  final SupabaseClient client;
  ProductRemoteDataSourceImpl(this.client);

  @override
  Future<List<ProductEntity>> getProducts() async {
    final data = await client
        .from('coffeeProducts')
        .select()
        .order('id', ascending: true);

    return (data as List).map((p) => ProductEntity(
      id: p['id'],
      name: p['name'] ?? '',
      price: p['price'] ?? 0,
      rating: (p['rating'] as num).toDouble(),
      tag: p['tag'] ?? '',
      image: p['image'] ?? '',
      category: p['category'] ?? '',
    )).toList();
  }
}
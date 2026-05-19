import 'package:supabase_flutter/supabase_flutter.dart';
import '../../domain/entities/order_entity.dart';

abstract class OrderRemoteDataSource {
  Future<OrderEntity> createOrder({
    required List<Map<String, dynamic>> items,
    required int total,
    required String paymentMethod,
  });

  Future<List<OrderEntity>> getOrders();
  Future<OrderEntity> getLastOrder();
}

class OrderRemoteDataSourceImpl implements OrderRemoteDataSource {
  final SupabaseClient client;
  OrderRemoteDataSourceImpl(this.client);

  OrderEntity _fromMap(Map<String, dynamic> data) {
    return OrderEntity(
      id: data['id'],
      userId: data['user_id'],
      items: List<Map<String, dynamic>>.from(data['items'] ?? []),
      total: data['total'] ?? 0,
      paymentMethod: data['payment_method'] ?? '',
      status: data['status'] ?? 'pending',
      createdAt: DateTime.parse(data['created_at']),
    );
  }

  @override
  Future<OrderEntity> createOrder({
    required List<Map<String, dynamic>> items,
    required int total,
    required String paymentMethod,
  }) async {
    final userId = client.auth.currentUser?.id;
    if (userId == null) throw Exception('User not found');

    final data = await client.from('orders').insert({
      'user_id': userId,
      'items': items,
      'total': total,
      'payment_method': paymentMethod,
      'status': 'pending',
    }).select().single();

    return _fromMap(data);
  }

  @override
  Future<List<OrderEntity>> getOrders() async {
    final userId = client.auth.currentUser?.id;
    if (userId == null) return [];

    final data = await client
        .from('orders')
        .select()
        .eq('user_id', userId)
        .order('created_at', ascending: false);

    return (data as List).map((o) => _fromMap(o)).toList();
  }

  @override
  Future<OrderEntity> getLastOrder() async {
    final userId = client.auth.currentUser?.id;
    if (userId == null) throw Exception('User not found');

    final data = await client
        .from('orders')
        .select()
        .eq('user_id', userId)
        .order('created_at', ascending: false)
        .limit(1)
        .single();

    return _fromMap(data);
  }
}
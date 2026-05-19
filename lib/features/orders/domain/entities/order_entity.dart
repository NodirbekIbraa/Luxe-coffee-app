import 'package:equatable/equatable.dart';

class OrderEntity extends Equatable {
  final int id;
  final String userId;
  final List<Map<String, dynamic>> items;
  final int total;
  final String paymentMethod;
  final String status;
  final DateTime createdAt;

  const OrderEntity({
    required this.id,
    required this.userId,
    required this.items,
    required this.total,
    required this.paymentMethod,
    required this.status,
    required this.createdAt,
  });

  @override
  List<Object> get props =>
      [id, userId, items, total, paymentMethod, status, createdAt];
}
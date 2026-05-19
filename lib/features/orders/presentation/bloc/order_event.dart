import 'package:equatable/equatable.dart';

abstract class OrderEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class CreateOrderEvent extends OrderEvent {
  final List<Map<String, dynamic>> items;
  final int total;
  final String paymentMethod;

  CreateOrderEvent({
    required this.items,
    required this.total,
    required this.paymentMethod,
  });

  @override
  List<Object> get props => [items, total, paymentMethod];
}

class GetOrdersEvent extends OrderEvent {}
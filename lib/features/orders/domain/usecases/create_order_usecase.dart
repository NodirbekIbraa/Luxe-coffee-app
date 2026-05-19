import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/order_entity.dart';
import '../repositories/order_repository.dart';

class CreateOrderUseCase implements UseCase<OrderEntity, CreateOrderParams> {
  final OrderRepository repository;
  CreateOrderUseCase(this.repository);

  @override
  Future<Either<Failure, OrderEntity>> call(CreateOrderParams params) {
    return repository.createOrder(
      items: params.items,
      total: params.total,
      paymentMethod: params.paymentMethod,
    );
  }
}

class CreateOrderParams extends Equatable {
  final List<Map<String, dynamic>> items;
  final int total;
  final String paymentMethod;

  const CreateOrderParams({
    required this.items,
    required this.total,
    required this.paymentMethod,
  });

  @override
  List<Object> get props => [items, total, paymentMethod];
}
import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/order_entity.dart';
import '../../domain/repositories/order_repository.dart';
import '../datasources/order_remote_datasource.dart';

class OrderRepositoryImpl implements OrderRepository {
  final OrderRemoteDataSource dataSource;
  OrderRepositoryImpl(this.dataSource);

  @override
  Future<Either<Failure, OrderEntity>> createOrder({
    required List<Map<String, dynamic>> items,
    required int total,
    required String paymentMethod,
  }) async {
    try {
      final order = await dataSource.createOrder(
        items: items,
        total: total,
        paymentMethod: paymentMethod,
      );
      return Right(order);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<OrderEntity>>> getOrders() async {
    try {
      final orders = await dataSource.getOrders();
      return Right(orders);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, OrderEntity>> getLastOrder() async {
    try {
      final order = await dataSource.getLastOrder();
      return Right(order);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
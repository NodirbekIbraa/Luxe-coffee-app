import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/usecases/create_order_usecase.dart';
import '../../domain/usecases/get_orders_usecase.dart';
import 'order_event.dart';
import 'order_state.dart';

class OrderBloc extends Bloc<OrderEvent, OrderState> {
  final CreateOrderUseCase createOrder;
  final GetOrdersUseCase getOrders;

  OrderBloc({
    required this.createOrder,
    required this.getOrders,
  }) : super(OrderInitial()) {
    on<CreateOrderEvent>(_onCreateOrder);
    on<GetOrdersEvent>(_onGetOrders);
  }

  Future<void> _onCreateOrder(
      CreateOrderEvent event, Emitter<OrderState> emit) async {
    emit(OrderLoading());
    final result = await createOrder(CreateOrderParams(
      items: event.items,
      total: event.total,
      paymentMethod: event.paymentMethod,
    ));
    result.fold(
          (failure) => emit(OrderError(failure.message)),
          (order) => emit(OrderCreated(order)),
    );
  }

  Future<void> _onGetOrders(
      GetOrdersEvent event, Emitter<OrderState> emit) async {
    emit(OrderLoading());
    final result = await getOrders(NoParams());
    result.fold(
          (failure) => emit(OrderError(failure.message)),
          (orders) => emit(OrdersLoaded(orders)),
    );
  }
}
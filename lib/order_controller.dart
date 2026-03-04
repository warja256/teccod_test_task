import 'package:teccod_test_task/api_exception.dart';
import 'package:teccod_test_task/create_order_method.dart';
import 'package:teccod_test_task/order_model.dart';

class OrderController {
  OrderState state = OrderInitial();

  void Function(OrderState)? onStateChanged;

  void submitOrder(int userId, int serviceId) async {
    state = OrderLoading();
    onStateChanged?.call(state);
    try {
      final order = await createOrder(userId: userId, serviceId: serviceId);
      state = OrderSuccess(order: order);
      onStateChanged?.call(state);
    } on ApiException catch (e) {
      state = OrderError(message: e.message);
      onStateChanged?.call(state);
    } catch (e) {
      state = OrderError(message: e.toString());
      onStateChanged?.call(state);
    }
  }
}

abstract class OrderState {}

class OrderInitial extends OrderState {}

class OrderLoading extends OrderState {}

class OrderSuccess extends OrderState {
  final OrderModel order;

  OrderSuccess({required this.order});
}

class OrderError extends OrderState {
  final String message;

  OrderError({required this.message});
}

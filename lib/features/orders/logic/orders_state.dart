import '../model/tow_order_model.dart';

class OrdersState {
  final List<TowOrder> orders;

  const OrdersState({required this.orders});

  factory OrdersState.initial() {
    return const OrdersState(orders: []);
  }
}

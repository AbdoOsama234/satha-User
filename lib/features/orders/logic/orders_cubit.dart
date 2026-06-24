import 'package:flutter_bloc/flutter_bloc.dart';
import 'orders_state.dart';
import '../model/tow_order_model.dart';

class OrdersCubit extends Cubit<OrdersState> {
  OrdersCubit() : super(OrdersState.initial());

  // ================= ADD =================
  void addOrder(TowOrder order) {
    emit(
      OrdersState(
        orders: [order, ...state.orders],
      ),
    );
  }

  // ================= ACCEPT =================
  void acceptOrder(String orderId) {
    final updatedOrders = state.orders.map((o) {
      if (o.id == orderId) {
        return o.copyWith(status: OrderStatus.accepted);
      }
      return o;
    }).toList();

    emit(OrdersState(orders: updatedOrders));
  }

  // ================= CANCEL =================
  void cancelOrder(String orderId) {
    final updatedOrders = state.orders.map((o) {
      if (o.id == orderId) {
        return o.copyWith(status: OrderStatus.cancelled);
      }
      return o;
    }).toList();

    emit(OrdersState(orders: updatedOrders));
  }

  // ================= COMPLETE =================
  void completeOrder(String orderId) {
    final updatedOrders = state.orders.map((o) {
      if (o.id == orderId) {
        return o.copyWith(status: OrderStatus.completed);
      }
      return o;
    }).toList();

    emit(OrdersState(orders: updatedOrders));
  }

  // ================= UPDATE =================
  void updateOrder(TowOrder updatedOrder) {
    final updatedList = state.orders.map((o) {
      return o.id == updatedOrder.id ? updatedOrder : o;
    }).toList();

    emit(OrdersState(orders: updatedList));
  }
}

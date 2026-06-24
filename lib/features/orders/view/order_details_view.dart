import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../logic/orders_cubit.dart';
import '../logic/orders_state.dart';
import '../model/tow_order_model.dart';
import 'order_details_content.dart';

class OrderDetailsView extends StatelessWidget {
  final String orderId;

  const OrderDetailsView({
    super.key,
    required this.orderId,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OrdersCubit, OrdersState>(
      builder: (context, state) {
        final order = state.orders.firstWhere(
              (o) => o.id == orderId,
        );

        return OrderDetailsContent(order: order);
      },
    );
  }
}

import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../logic/orders_cubit.dart';
import '../model/tow_order_model.dart';

class OrderDetailsContent extends StatefulWidget {
  final TowOrder order;

  const OrderDetailsContent({super.key, required this.order});

  static const Color _bg = Color(0xFF0F1115);
  static const Color _card = Color(0xFF161A22);
  static const Color _accent = Color(0xFFEF5A28);

  @override
  State<OrderDetailsContent> createState() =>
      _OrderDetailsContentState();
}

class _OrderDetailsContentState
    extends State<OrderDetailsContent> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: OrderDetailsContent._bg,
      body: SafeArea(
        child: Column(
          children: [
            _header(context),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    _orderCard(),
                    const SizedBox(height: 24),
                    _financialCard(),
                    const SizedBox(height: 24),
                    _actionSection(context),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// ================= HEADER =================
  Widget _header(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back_ios_new_rounded,
                color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
          const Spacer(),
          const Text(
            'تفاصيل الطلب',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w800,
            ),
          ),
          const Spacer(),
          _statusChip(),
        ],
      ),
    );
  }

  /// ================= STATUS =================
  Widget _statusChip() {
    late Color color;
    late String text;

    switch (widget.order.status) {
      case OrderStatus.pending:
        color = Colors.orange;
        text = 'قيد الانتظار';
        break;
      case OrderStatus.accepted:
        color = Colors.blueAccent;
        text = 'مقبول';
        break;
      case OrderStatus.completed:
        color = Colors.greenAccent;
        text = 'مكتمل';
        break;
      case OrderStatus.cancelled:
        color = Colors.redAccent;
        text = 'ملغي';
        break;
    }

    return Container(
      padding:
      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color),
      ),
      child: Text(
        text,
        style:
        TextStyle(color: color, fontWeight: FontWeight.bold),
      ),
    );
  }

  /// ================= ORDER DATA =================
  Widget _orderCard() {
    return _glassCard(
      child: Column(
        children: [

          _row(Icons.local_shipping, 'نوع السطحة',
              widget.order.truckType),

          _divider(),

          _row(Icons.directions_car, 'نوع المركبة',
              widget.order.vehicleType ?? "-"),

          _divider(),

          _row(Icons.my_location, 'الاستلام',
              widget.order.pickup),

          _divider(),

          _row(Icons.location_on, 'التسليم',
              widget.order.dropoff),

          _divider(),

          _row(Icons.calendar_month, 'الموعد',
              DateFormat('yyyy/MM/dd - hh:mm a')
                  .format(widget.order.dateTime)),

          if (widget.order.hasIssue == true) ...[
            _divider(),
            _row(Icons.build, 'نوع العطل',
                widget.order.issueType ?? "-"),

            if ((widget.order.issueDescription ?? "")
                .isNotEmpty) ...[
              _divider(),
              _row(Icons.notes, 'تفاصيل إضافية',
                  widget.order.issueDescription!),
            ],
          ],

          if (widget.order.isUrgent == true) ...[
            _divider(),
            _row(Icons.flash_on, 'خدمة عاجلة', 'نعم',
                valueColor: Colors.redAccent),
          ],

          _divider(),

          _row(Icons.payments, 'طريقة الدفع',
              widget.order.paymentMethod == "card"
                  ? "بطاقة"
                  : "نقدًا"),
        ],
      ),
    );
  }

  /// ================= FINANCIAL =================
  Widget _financialCard() {
    final price = widget.order.price.toInt();
    final deposit = (price * 0.3).toInt();
    final remaining = price - deposit;

    return _glassCard(
      child: Column(
        children: [
          _row(Icons.payments, 'السعر الإجمالي',
              '$price ريال',
              valueColor: OrderDetailsContent._accent),

          const SizedBox(height: 16),

          _row(Icons.account_balance_wallet,
              'المقدم (30%)',
              '$deposit ريال',
              valueColor: OrderDetailsContent._accent),

          _divider(),

          _row(Icons.receipt_long, 'المتبقي',
              '$remaining ريال'),
        ],
      ),
    );
  }

  /// ================= ACTIONS =================
  Widget _actionSection(BuildContext context) {
    if (widget.order.status == OrderStatus.pending) {
      return _cancelButton(context);
    }

    if (widget.order.status == OrderStatus.accepted) {
      return _paymentButton();
    }

    return const SizedBox.shrink();
  }

  Widget _cancelButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.red,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18)),
        ),
        onPressed: () {
          context
              .read<OrdersCubit>()
              .cancelOrder(widget.order.id);
        },
        child: const Text(
          'إلغاء الطلب',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _paymentButton() {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.greenAccent,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18)),
        ),
        onPressed: () {
          // بوابة الدفع
        },
        child: const Text(
          'دفع المقدم',
          style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  /// ================= UI HELPERS =================
  Widget _glassCard({required Widget child}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(22),
      child: BackdropFilter(
        filter:
        ImageFilter.blur(sigmaX: 14, sigmaY: 14),
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color:
            OrderDetailsContent._card.withOpacity(0.9),
            borderRadius:
            BorderRadius.circular(22),
          ),
          child: child,
        ),
      ),
    );
  }

  Widget _row(
      IconData icon,
      String title,
      String value, {
        Color valueColor = Colors.white,
      }) {
    return Row(
      crossAxisAlignment:
      CrossAxisAlignment.start,
      children: [
        Icon(icon,
            color:
            OrderDetailsContent._accent),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [
              Text(title,
                  style: const TextStyle(
                      color: Colors.white54,
                      fontSize: 12)),
              const SizedBox(height: 4),
              Text(
                value,
                style: TextStyle(
                  color: valueColor,
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _divider() =>
      Divider(color: Colors.white.withOpacity(0.08),
          height: 24);
}

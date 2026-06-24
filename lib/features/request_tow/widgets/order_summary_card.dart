import 'package:flutter/material.dart';

class OrderSummaryCard extends StatelessWidget {
  const OrderSummaryCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade900,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text('تفاصيل الطلب', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 16)),
          SizedBox(height: 8),
          Text('نوع السطحة: لم يتم الاختيار بعد', style: TextStyle(color: Colors.white70)),
          SizedBox(height: 4),
          Text('موقع الاستلام: لم يتم الاختيار بعد', style: TextStyle(color: Colors.white70)),
          SizedBox(height: 4),
          Text('موقع التسليم: لم يتم الاختيار بعد', style: TextStyle(color: Colors.white70)),
          SizedBox(height: 4),
          Text('موعد النقل: لم يتم الاختيار بعد', style: TextStyle(color: Colors.white70)),
        ],
      ),
    );
  }
}

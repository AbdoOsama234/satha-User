import 'package:flutter/material.dart';
import 'package:intl/intl.dart';


import '../logic/tow_state.dart';

const _card2 = Color(0xff1C1C1C);
const _accent = Colors.red;

class SummaryCard extends StatelessWidget {
  final TowState state;
  const SummaryCard({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final truckTitle = state.selectedType ?? 'غير محدد';

    final dateText = state.selectedDateTime == null
        ? 'غير محدد'
        : DateFormat('yyyy / MM / dd — hh:mm a')
        .format(state.selectedDateTime!);

    final distanceText = state.distanceKm == null
        ? 'غير محسوبة'
        : '${state.distanceKm!.toStringAsFixed(1)} كم';

    final priceText = state.price == null
        ? '—'
        : '${state.price!.toStringAsFixed(0)} ريال';

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _card2,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// 🧾 Title
          const Text(
            'ملخص الطلب',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w800,
              fontSize: 15,
            ),
          ),

          const SizedBox(height: 14),

          _summaryRow('السطحة', truckTitle),
          const SizedBox(height: 8),

          _summaryRow('الموعد', dateText),
          const SizedBox(height: 8),

          _summaryRow(
            'الاستلام',
            state.pickupLocation ?? 'لم يتم التحديد',
          ),
          const SizedBox(height: 8),

          _summaryRow(
            'التسليم',
            state.dropoffLocation ?? 'لم يتم التحديد',
          ),

          const SizedBox(height: 12),
          const Divider(color: Colors.white12, height: 1),
          const SizedBox(height: 12),

          /// 📏 Distance
          _summaryRow('المسافة', distanceText),
          const SizedBox(height: 8),

          /// 💰 Price (highlighted)
          Row(
            children: [
              SizedBox(
                width: 70,
                child: Text(
                  'السعر',
                  style: TextStyle(
                    color: Colors.grey.shade400,
                    fontSize: 12,
                  ),
                ),
              ),
              Expanded(
                child: Text(
                  priceText,
                  style: TextStyle(
                    color: state.price == null
                        ? Colors.grey
                        : Colors.greenAccent,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          /// ✅ Status
          Text(
            state.isValid
                ? 'جاهز للتأكيد ✅'
                : 'كمّل البيانات عشان تقدر تأكد الطلب.',
            style: TextStyle(
              color:
              state.isValid ? Colors.greenAccent : Colors.grey.shade400,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _summaryRow(String k, String v) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 70,
          child: Text(
            k,
            style: TextStyle(
              color: Colors.grey.shade400,
              fontSize: 12,
            ),
          ),
        ),
        Expanded(
          child: Text(
            v,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12.5,
              height: 1.3,
            ),
          ),
        ),
      ],
    );
  }
}

 import 'package:flutter/material.dart';

const _card = Color(0xff171717);
const _accent = Colors.red;

class HeaderHint extends StatelessWidget {
  const HeaderHint({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: _card,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white10),
      ),
      child: Row(
        children: [
          Container(
            height: 40,
            width: 40,
            decoration: BoxDecoration(
              color: _accent.withOpacity(0.16),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(Icons.info_outline_rounded, color: _accent),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'حدد المواقع، نوع السطحة، ثم الموعد. بعدها هنراجع الطلب قبل الإرسال.',
              style: TextStyle(color: Colors.grey.shade300, height: 1.3, fontSize: 12.5),
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';

class DateTimePickerCard extends StatelessWidget {
  const DateTimePickerCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade900,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('موعد النقل', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          ElevatedButton.icon(
            onPressed: () {
              // Show date picker
            },
            icon: const Icon(Icons.calendar_today),
            label: const Text('اختر التاريخ والوقت'),
          ),
        ],
      ),
    );
  }
}

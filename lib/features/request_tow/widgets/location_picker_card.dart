import 'package:flutter/material.dart';

class LocationPickerCard extends StatelessWidget {
  const LocationPickerCard({super.key});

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
          const Text('موقع الاستلام', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          ElevatedButton.icon(
            onPressed: () {
              // افتح خرائط أو picker
            },
            icon: const Icon(Icons.location_on),
            label: const Text('اختر موقع الاستلام'),
          ),
          const SizedBox(height: 12),
          const Text('موقع التسليم', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          ElevatedButton.icon(
            onPressed: () {
              // افتح خرائط أو picker
            },
            icon: const Icon(Icons.location_on),
            label: const Text('اختر موقع التسليم'),
          ),
        ],
      ),
    );
  }
}

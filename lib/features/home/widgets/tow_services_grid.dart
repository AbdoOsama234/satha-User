import 'package:flutter/material.dart';

class TowServicesGrid extends StatelessWidget {
  final Function(String type) onSelect;
  const TowServicesGrid({super.key, required this.onSelect});

  @override
  Widget build(BuildContext context) {
    final services = [
      ('سطحة عادية', Icons.local_shipping_rounded),
      ('سطحة هيدروليك', Icons.precision_manufacturing_rounded),
      ('سحب سيارات', Icons.car_crash_rounded),
      ('مساعدة على الطريق', Icons.support_agent_rounded),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'أنواع السطحات',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: services.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            childAspectRatio: 1.1,
          ),
          itemBuilder: (_, i) {
            return InkWell(
              borderRadius: BorderRadius.circular(18),
              onTap: () => onSelect(services[i].$1),
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xff171717),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: Colors.white10),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(services[i].$2, color: Colors.red, size: 36),
                    const SizedBox(height: 10),
                    Text(
                      services[i].$1,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}

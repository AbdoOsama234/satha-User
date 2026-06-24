import 'package:flutter/material.dart';
import '../model/truck_type_model.dart';

const _card = Color(0xff171717);
const _accent = Colors.red;

class TruckItemCard extends StatelessWidget {
  final TruckType truck;
  final bool isSelected;

  final VoidCallback onTap;

  const TruckItemCard({
    super.key,
    required this.truck,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: isSelected ? _accent.withOpacity(0.14) : _card,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: isSelected ? _accent : Colors.white10,
              width: isSelected ? 1.2 : 1,
            ),
          ),
          child: Row(
            children: [
              Container(
                height: 44,
                width: 44,
                decoration: BoxDecoration(
                  color: isSelected ? _accent.withOpacity(0.18) : Colors.white10,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(truck.icon, color: _accent, size: 24),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(truck.title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 14.5)),
                    const SizedBox(height: 4),
                  ],
                ),
              ),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 180),
                child: isSelected
                    ? Container(
                  key: const ValueKey('selected'),
                  height: 26,
                  width: 26,
                  decoration: BoxDecoration(color: _accent, borderRadius: BorderRadius.circular(10)),
                  child: const Icon(Icons.check_rounded, color: Colors.white, size: 18),
                )
                    : Container(
                  key: const ValueKey('unselected'),
                  height: 26,
                  width: 26,
                  decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(10)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

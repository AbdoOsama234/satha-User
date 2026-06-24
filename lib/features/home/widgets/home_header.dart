import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Location'.tr(),
              style: const TextStyle(
                color: AppColors.textSub,
                fontSize: 12,
              ),
            ),
            const SizedBox(height: 4),
            const Row(
              children: [
                Icon(Icons.location_on,
                    color: AppColors.primary, size: 16),
                SizedBox(width: 4),
                Text(
                  'الدمام، السعودية',
                  style: TextStyle(
                    color: AppColors.textMain,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ],
        ),
        Row(
          children: const [
            Icon(Icons.notifications_none, color: Colors.white),
            SizedBox(width: 12),
            CircleAvatar(radius: 14, backgroundColor: Colors.white),
          ],
        ),
      ],
    );
  }
}

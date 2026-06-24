import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../views/user_home_view.dart';

class TowFilterChips extends StatelessWidget {
  final HomeTab selected;
  final ValueChanged<HomeTab> onChanged;

  const TowFilterChips({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ListView(
        scrollDirection: Axis.horizontal,
        physics:  BouncingScrollPhysics(),
        children: [
          _chip('All'.tr(), HomeTab.all),
          _chip('Truck'.tr(), HomeTab.towing),
          _chip('Mobile Repair'.tr(), HomeTab.repair),
          _chip('Fast service'.tr(), HomeTab.quickService),
          _chip('near by'.tr(), HomeTab.nearby),
        ],
      ),
    );
  }

  Widget _chip(String title, HomeTab tab) {
    final bool active = selected == tab;

    return InkWell(
      onTap: () => onChanged(tab),
      borderRadius: BorderRadius.circular(24),
      child: Container(
        width: 100, // 👈 هنا خليناها أعرض
        margin:  EdgeInsets.only(right: 12),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          gradient: active ? AppColors.primaryGradient : null,
          color: active ? null : Colors.white.withOpacity(0.08),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: active
                ? Colors.transparent
                : Colors.white.withOpacity(0.1),
          ),
        ),
        child: Text(
          title,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: active ? FontWeight.bold : FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

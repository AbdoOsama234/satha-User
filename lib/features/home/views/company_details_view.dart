import 'dart:ui';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_colors.dart';
import '../../request_tow/view/booking_truck_dialog.dart';
import '../data/tow_provider_model.dart';
import '../../request_tow/logic/tow_cubit.dart';

class CompanyDetailsView extends StatelessWidget {
  final TowProvider provider;

  const CompanyDetailsView({
    super.key,
    required this.provider,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: Stack(
        children: [

          /// ================= SCROLL =================
          CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [

              /// ================= HEADER =================
              SliverToBoxAdapter(
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [

                    /// IMAGE
                    SizedBox(
                      height: 320,
                      width: double.infinity,
                      child: Image.asset(
                        provider.image,
                        fit: BoxFit.cover,
                      ),
                    ),

                    /// ✅ DARK GRADIENT (RTL/LTR auto)
                    Positioned.fill(
                      child: Container(
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            begin: AlignmentDirectional.centerStart,
                            end: AlignmentDirectional.centerEnd,
                            colors: [
                              Colors.black87,
                              Colors.transparent,
                            ],
                          ),
                        ),
                      ),
                    ),

                    /// ✅ BACK BUTTON (Directional)
                    PositionedDirectional(
                      top: 60,
                      start: 16,
                      child: _glassCircleBtn(
                        icon: Icons.arrow_back_ios_new,
                        onTap: () => Navigator.pop(context),
                      ),
                    ),

                    /// TITLE CARD
                    Positioned(
                      bottom: -40,
                      left: 20,
                      right: 20,
                      child: _glassCard(
                        Padding(
                          padding: const EdgeInsets.all(22),
                          child: Column(
                            crossAxisAlignment:
                            CrossAxisAlignment.start,
                            children: [

                              Text(
                                provider.name,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              const SizedBox(height: 14),

                              Row(
                                children: [

                                  /// RATING
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 12, vertical: 6),
                                    decoration: BoxDecoration(
                                      gradient:
                                      AppColors.primaryGradient,
                                      borderRadius:
                                      BorderRadius.circular(20),
                                    ),
                                    child: Row(
                                      children: [
                                        const Icon(Icons.star,
                                            size: 14,
                                            color: Colors.white),
                                        const SizedBox(width: 4),
                                        Text(
                                          provider.rating
                                              .toStringAsFixed(1),
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontWeight:
                                            FontWeight.bold,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                  const SizedBox(width: 14),

                                  const Icon(
                                    Icons.location_on,
                                    size: 16,
                                    color: Colors.white70,
                                  ),

                                  const SizedBox(width: 4),

                                  Expanded(
                                    child: Text(
                                      provider.coverage,
                                      overflow:
                                      TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        color: Colors.white70,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              /// ================= BODY =================
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(
                    20, 80, 20, 140),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([

                    /// BADGES
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: [
                        _serviceChip(
                          _getServiceTitle(
                              provider.serviceType),
                        ),
                        if (provider.isNearby)
                          const NearbyBadge(),
                      ],
                    ),

                    const SizedBox(height: 36),

                    _section(
                      title: 'service_about'.tr(),
                      child: const Text(
                        'مزود خدمة محترف يقدم استجابة سريعة والتزام كامل بالمواعيد مع ضمان نقل آمن واحترافي.',
                        style: TextStyle(
                          color: Colors.white70,
                          height: 1.7,
                        ),
                      ),
                    ),

                    _section(
                      title: 'service_price'.tr(),
                      child: Row(
                        children: [
                          const Icon(Icons.payments,
                              color: AppColors.primary),
                          const SizedBox(width: 10),
                          Text(
                            '${provider.price.toStringAsFixed(0)} ${'currency_sar'.tr()}',
                            style: const TextStyle(
                              color: AppColors.primary,
                              fontSize: 24,
                              fontWeight:
                              FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),

                    _section(
                      title: 'service_reviews'.tr(),
                      child: Column(
                        children: const [
                          ReviewItem(
                              'خدمة ممتازة وسرعة في الوصول', 5),
                          ReviewItem(
                              'تعامل محترم وسعر مناسب', 4),
                        ],
                      ),
                    ),
                  ]),
                ),
              ),
            ],
          ),

          /// ================= BOOK BUTTON =================
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.bg,
                border: Border(
                  top: BorderSide(
                    color:
                    Colors.white.withOpacity(.08),
                  ),
                ),
              ),
              child: SizedBox(
                height: 58,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    elevation: 0,
                    backgroundColor:
                    AppColors.primary,
                    shape:
                    RoundedRectangleBorder(
                      borderRadius:
                      BorderRadius.circular(20),
                    ),
                  ),
                  onPressed: () =>
                      _onBookPressed(context),
                  child:  Text(
                    'book_now'.tr(),
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _onBookPressed(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => BlocProvider(
        create: (_) => TowCubit(),
        child:
        BookingTruckDialog(provider: provider),
      ),
    );
  }

  static String _getServiceTitle(
      ServiceType type) {
    switch (type) {
      case ServiceType.towing:
        return 'سطحة سيارات';
      case ServiceType.repair:
        return 'إصلاح متنقل';
      case ServiceType.quickService:
        return 'خدمة سريعة';
    }
  }

  static Widget _glassCard(Widget child) {
    return ClipRRect(
      borderRadius:
      BorderRadius.circular(24),
      child: BackdropFilter(
        filter:
        ImageFilter.blur(sigmaX: 18, sigmaY: 18),
        child: Container(
          decoration: BoxDecoration(
            color:
            Colors.white.withOpacity(0.08),
            borderRadius:
            BorderRadius.circular(24),
            border: Border.all(
              color: Colors.white
                  .withOpacity(0.12),
            ),
          ),
          child: child,
        ),
      ),
    );
  }

  static Widget _glassCircleBtn({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return ClipRRect(
      borderRadius:
      BorderRadius.circular(50),
      child: BackdropFilter(
        filter:
        ImageFilter.blur(sigmaX: 14, sigmaY: 14),
        child: InkWell(
          onTap: onTap,
          child: Container(
            padding:
            const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white
                  .withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child:
            Icon(icon, color: Colors.white),
          ),
        ),
      ),
    );
  }

  static Widget _serviceChip(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(
          horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        gradient:
        AppColors.primaryGradient,
        borderRadius:
        BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 12,
          fontWeight:
          FontWeight.w600,
        ),
      ),
    );
  }

  static Widget _section({
    required String title,
    required Widget child,
  }) {
    return Padding(
      padding:
      const EdgeInsets.only(bottom: 30),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight:
              FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          _glassCard(
            Padding(
              padding:
              const EdgeInsets.all(18),
              child: child,
            ),
          ),
        ],
      ),
    );
  }
}

/// ===== NEARBY BADGE =====
class NearbyBadge extends StatelessWidget {
  const NearbyBadge({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
          horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.green.withOpacity(.2),
        borderRadius:
        BorderRadius.circular(20),
      ),
      child: const Text(
        'قريب منك',
        style: TextStyle(
          color: Colors.greenAccent,
          fontSize: 12,
        ),
      ),
    );
  }
}

/// ===== REVIEW ITEM =====
class ReviewItem extends StatelessWidget {
  final String text;
  final int stars;

  const ReviewItem(this.text, this.stars,
      {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:
      const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          Row(
            children: List.generate(
              stars,
                  (_) => const Icon(
                Icons.star,
                size: 14,
                color:
                AppColors.primary,
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            text,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}

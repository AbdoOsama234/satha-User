import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constants/app_colors.dart';
import '../../emergency/logic/emergency_cubit.dart';
import '../../emergency/repository/emergency_repository.dart';
import '../../emergency/view/emergency_map_view.dart';
import '../data/tow_provider_model.dart';
import '../data/tow_provider_data.dart';
import '../widgets/home_header.dart';
import '../widgets/tow_filter_chips.dart';
import '../widgets/company_card.dart';
import 'company_details_view.dart';

enum HomeTab {
  all,
  towing,
  repair,
  quickService,
  nearby,
}

class UserHomeView extends StatefulWidget {
  const UserHomeView({super.key});

  @override
  State<UserHomeView> createState() => _UserHomeViewState();
}

class _UserHomeViewState extends State<UserHomeView> {
  HomeTab currentTab = HomeTab.all;

  List<TowProvider> get filteredProviders {
    switch (currentTab) {
      case HomeTab.towing:
        return towProviders
            .where((p) => p.serviceType == ServiceType.towing)
            .toList();

      case HomeTab.repair:
        return towProviders
            .where((p) => p.serviceType == ServiceType.repair)
            .toList();

      case HomeTab.quickService:
        return towProviders
            .where((p) => p.serviceType == ServiceType.quickService)
            .toList();

      case HomeTab.nearby:
        return towProviders.where((p) => p.isNearby).toList();

      case HomeTab.all:
      default:
        return towProviders;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// ===== HEADER =====
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                       HomeHeader(),
                      const SizedBox(height: 24),

                       Text(
                        'choose_service_title'.tr(),
                        style: TextStyle(
                          color: AppColors.textMain,
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          height: 1.3,
                        ),
                      ),

                      const SizedBox(height: 20),

                      TowFilterChips(
                        selected: currentTab,
                        onChanged: (tab) {
                          setState(() => currentTab = tab);
                        },
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 12),

                /// ===== LIST =====
                Expanded(
                  child: filteredProviders.isEmpty
                      ? const _EmptyState()
                      : ListView.builder(
                    padding:
                    const EdgeInsets.fromLTRB(16, 12, 16, 120),
                    itemCount: filteredProviders.length,
                    itemBuilder: (_, index) {
                      final p = filteredProviders[index];
                      return Padding(
                        padding:
                        const EdgeInsets.only(bottom: 16),
                        child: CompanyCard(
                          imagePath: p.image,
                          companyName: p.name,
                          towType: p.serviceType.name,
                          coverage: p.coverage,
                          price: p.price,
                          rating: p.rating,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    CompanyDetailsView(
                                        provider: p),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),

            /// ================= EMERGENCY FAB =================
            Positioned(
              bottom: 24,
              right: 16,
              child: FloatingActionButton.extended(
                backgroundColor: Colors.red.shade900,
                elevation: 12,
                icon: const Icon(Icons.car_crash_rounded),
                label: Text("Emergency".tr()),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => BlocProvider(
                        create: (_) =>
                            EmergencyCubit(EmergencyRepository()),
                        child: const EmergencyMapView(),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.search_off,
            size: 70,
            color: AppColors.primary.withOpacity(0.4),
          ),
          const SizedBox(height: 16),
          const Text(
            "لا توجد نتائج حالياً",
            style: TextStyle(
              color: AppColors.textMain,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            "جرّب اختيار تصنيف آخر",
            style: TextStyle(
              color: AppColors.textSub,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}

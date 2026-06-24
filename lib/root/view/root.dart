import 'dart:ui';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';

import '../../core/constants/app_colors.dart';
import '../../features/home/views/user_home_view.dart';
import '../../features/orders/view/orders_view.dart';
import '../../features/profile/view/profile_view.dart';
import '../../features/tracking/view/tracking_view.dart';
import '../logic/root_cubit.dart';

class RootView extends StatelessWidget {
  const RootView({super.key});

  Color get _bg => Colors.black;
  Color get _inactive => Colors.grey.shade400;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RootCubit, int>(
      builder: (context, index) {
        return Scaffold(
          backgroundColor: _bg,
          extendBody: true,

          body: IndexedStack(
            index: index,
            children:  [
              UserHomeView(),
              OrdersView(),
              TrackingView(),
              ProfileView(),
            ],
          ),

          /// 🧊 Glass Salomon Bottom Bar
          bottomNavigationBar: Padding(
            padding:  EdgeInsets.all(16),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(28),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(28),
                    border: Border.all(
                      color: Colors.white.withOpacity(0.15),
                    ),
                  ),
                  child: SalomonBottomBar(
                    currentIndex: index,
                    onTap: (i) =>
                        context.read<RootCubit>().changeTab(i),

                    /// 🎨 ألوان من الجريدينت
                    selectedItemColor: AppColors.primary,
                    unselectedItemColor: _inactive,

                    items: [
                      SalomonBottomBarItem(
                        icon:  Icon(Icons.home_rounded),
                        title: Text("Home".tr(),),),
                      SalomonBottomBarItem(
                        icon:  Icon(Icons.list_alt_rounded),
                        title:  Text("My_orders".tr()),
                      ),
                      SalomonBottomBarItem(
                        icon:  Icon(Icons.location_on_rounded),
                        title:  Text("Tracking".tr(),)
                      ),
                      SalomonBottomBarItem(
                        icon:  Icon(Icons.person_rounded),
                        title:  Text("My_profile".tr()),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

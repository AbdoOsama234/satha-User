import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart' as maps;

import '../logic/emergency_cubit.dart';
import '../logic/emergency_state.dart';
import 'emergency_providers_view.dart';

class EmergencySearchingView extends StatefulWidget {
  final maps.LatLng latLng;
  final String address;

  const EmergencySearchingView({
    super.key,
    required this.latLng,
    required this.address,
  });

  @override
  State<EmergencySearchingView> createState() =>
      _EmergencySearchingViewState();
}

class _EmergencySearchingViewState
    extends State<EmergencySearchingView>
    with SingleTickerProviderStateMixin {

  late final AnimationController _pulseController;

  @override
  void initState() {
    super.initState();

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat(reverse: true);

    /// 🔥 نبدأ البحث
    context.read<EmergencyCubit>().searchProviders();
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<EmergencyCubit, EmergencyState>(
      listener: (context, state) {

        /// ✅ أول ما التحميل يخلص ننقل
        if (state is EmergencyProvidersLoaded) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (_) => EmergencyProvidersView(
                address: widget.address,
                latLng: widget.latLng,
              ),
            ),
          );
        }

        if (state is EmergencyError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: Colors.redAccent,
            ),
          );
          Navigator.pop(context);
        }
      },
      child: Scaffold(
        backgroundColor: Colors.black,
        body: Stack(
          children: [

            /// 🔥 Emergency Pulse Background
            Positioned.fill(
              child: AnimatedBuilder(
                animation: _pulseController,
                builder: (_, __) {
                  return Container(
                    decoration: BoxDecoration(
                      gradient: RadialGradient(
                        radius: 1.3,
                        colors: [
                          Colors.redAccent.withOpacity(
                              0.15 + (_pulseController.value * 0.25)),
                          Colors.black,
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            /// 🔥 Content
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [

                  AnimatedBuilder(
                    animation: _pulseController,
                    builder: (_, __) {
                      return Container(
                        padding: const EdgeInsets.all(30),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.redAccent.withOpacity(
                              0.3 + (_pulseController.value * 0.3)),
                        ),
                        child: const Icon(
                          Icons.car_crash_rounded,
                          size: 48,
                          color: Colors.redAccent,
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 30),

                  const CircularProgressIndicator(
                    color: Colors.redAccent,
                    strokeWidth: 3,
                  ),

                  const SizedBox(height: 24),

                  const Text(
                    'جاري البحث عن أقرب سطحة',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    'يتم الآن التواصل مع المزودين القريبين منك',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white70,
                      height: 1.6,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

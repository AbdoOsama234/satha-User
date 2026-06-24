import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart' as maps;

import '../../home/data/tow_provider_model.dart';
import '../logic/emergency_cubit.dart';
import '../logic/emergency_state.dart';
import 'emergency_payment_view.dart';

class EmergencyProvidersView extends StatefulWidget {
  final maps.LatLng latLng;
  final String address;

  const EmergencyProvidersView({
    super.key,
    required this.latLng,
    required this.address,
  });

  @override
  State<EmergencyProvidersView> createState() =>
      _EmergencyProvidersViewState();
}

class _EmergencyProvidersViewState
    extends State<EmergencyProvidersView>
    with SingleTickerProviderStateMixin {

  late final AnimationController _pageController;
  late final Animation<double> _fadeAnimation;
  late final Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();

    _pageController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    _fadeAnimation =
        CurvedAnimation(parent: _pageController, curve: Curves.easeOut);

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.1),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _pageController, curve: Curves.easeOut),
    );

    _pageController.forward();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text('السطحات القريبة'),
      ),
      body: BlocBuilder<EmergencyCubit, EmergencyState>(
        builder: (context, state) {

          if (state is EmergencyProvidersLoaded) {

            return FadeTransition(
              opacity: _fadeAnimation,
              child: SlideTransition(
                position: _slideAnimation,
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: state.providers.length,
                  itemBuilder: (_, index) {

                    final p = state.providers[index];

                    return _AnimatedProviderCard(
                      index: index,
                      provider: p,
                      onTap: () => _openSheet(context, p),
                    );
                  },
                ),
              ),
            );
          }

          return const Center(
            child: CircularProgressIndicator(
              color: Colors.redAccent,
            ),
          );
        },
      ),
    );
  }

  void _openSheet(BuildContext context, TowProvider provider) {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1C1C1C),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(24),
        ),
      ),
      builder: (_) {
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [

              Text(
                provider.name,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              Text(
                provider.coverage,
                style: const TextStyle(color: Colors.white70),
              ),

              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.redAccent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            EmergencyPaymentView(provider: provider),
                      ),
                    );
                  },
                  child: const Text(
                    'اختيار السطحة',
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
class _AnimatedProviderCard extends StatefulWidget {
  final TowProvider provider;
  final VoidCallback onTap;
  final int index;

  const _AnimatedProviderCard({
    required this.provider,
    required this.onTap,
    required this.index,
  });

  @override
  State<_AnimatedProviderCard> createState() =>
      _AnimatedProviderCardState();
}

class _AnimatedProviderCardState
    extends State<_AnimatedProviderCard>
    with SingleTickerProviderStateMixin {

  late final AnimationController _controller;
  late final Animation<double> _fade;
  late final Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );

    _fade = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    );

    _slide = Tween<Offset>(
      begin: const Offset(0, 0.2),
      end: Offset.zero,
    ).animate(_fade);

    Future.delayed(
      Duration(milliseconds: widget.index * 100),
          () => _controller.forward(),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fade,
      child: SlideTransition(
        position: _slide,
        child: Container(
          margin: const EdgeInsets.only(bottom: 14),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFF1C1C1C),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: Colors.white12),
          ),
          child: InkWell(
            onTap: widget.onTap,
            child: Row(
              children: [

                CircleAvatar(
                  radius: 26,
                  backgroundColor:
                  Colors.redAccent.withOpacity(0.2),
                  child: const Icon(
                    Icons.local_shipping,
                    color: Colors.redAccent,
                  ),
                ),

                const SizedBox(width: 14),

                Expanded(
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.provider.name,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        widget.provider.coverage,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),

                Text(
                  '${widget.provider.price.toStringAsFixed(0)} ر.س',
                  style: const TextStyle(
                    color: Colors.greenAccent,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

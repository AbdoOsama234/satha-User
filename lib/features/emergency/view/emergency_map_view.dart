import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart' as maps;

import '../logic/emergency_cubit.dart';
import '../logic/emergency_state.dart';
import 'emergency_searching_view.dart';

class EmergencyMapView extends StatefulWidget {
  const EmergencyMapView({super.key});

  @override
  State<EmergencyMapView> createState() => _EmergencyMapViewState();
}

class _EmergencyMapViewState extends State<EmergencyMapView> {
  maps.GoogleMapController? _controller;

  static const maps.LatLng _fallback =
  maps.LatLng(24.7136, 46.6753);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text('حدد موقعك الطارئ'),
      ),
      body: BlocBuilder<EmergencyCubit, EmergencyState>(
        builder: (context, state) {
          maps.LatLng? selected;
          String? address;
          bool loading = false;

          if (state is EmergencyLoading) {
            loading = true;
          }

          if (state is EmergencyLocationSelected) {
            selected = state.latLng;
            address = state.address;
          }

          return Stack(
            children: [
              maps.GoogleMap(
                initialCameraPosition: const maps.CameraPosition(
                  target: _fallback,
                  zoom: 14,
                ),
                onMapCreated: (c) => _controller = c,
                onTap: (latLng) {
                  context
                      .read<EmergencyCubit>()
                      .selectLocation(latLng);
                },
                markers: selected == null
                    ? {}
                    : {
                  maps.Marker(
                    markerId:
                    const maps.MarkerId('emergency'),
                    position: selected,
                  ),
                },
              ),

              if (loading)
                const Positioned(
                  bottom: 110,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: CircularProgressIndicator(
                      color: Colors.redAccent,
                    ),
                  ),
                ),

              if (selected != null && !loading)
                Positioned(
                  left: 16,
                  right: 16,
                  bottom: 90,
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1C1C1C),
                      borderRadius:
                      BorderRadius.circular(16),
                      border:
                      Border.all(color: Colors.white12),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.location_on,
                          color: Colors.redAccent,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            address ?? '',
                            style: const TextStyle(
                                color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

              if (selected != null && !loading)
                Positioned(
                  left: 16,
                  right: 16,
                  bottom: 20,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.redAccent,
                      minimumSize:
                      const Size.fromHeight(56),
                      shape: RoundedRectangleBorder(
                        borderRadius:
                        BorderRadius.circular(18),
                      ),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              EmergencySearchingView(
                                latLng: selected!,
                                address: address!,
                              ),
                        ),
                      );
                    },
                    child: const Text(
                      'تأكيد الموقع',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

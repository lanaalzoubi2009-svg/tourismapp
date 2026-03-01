import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../data/landmarks_data.dart';
import '../models/landmark.dart';

class NearestLandmarkPage extends StatefulWidget {
  const NearestLandmarkPage({super.key});

  @override
  State<NearestLandmarkPage> createState() => _NearestLandmarkPageState();
}

class _NearestLandmarkPageState extends State<NearestLandmarkPage> {
  Landmark? nearestLandmark;
  double? nearestDistance;
  Position? userPosition;

  @override
  void initState() {
    super.initState();
    _getNearestLandmark();
  }

  Future<void> _getNearestLandmark() async {
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    double minDistance = double.infinity;
    Landmark? closest;

    for (var landmark in landmarks) {
      double distance = Geolocator.distanceBetween(
        position.latitude,
        position.longitude,
        landmark.lat,
        landmark.lng,
      );

      if (distance < minDistance) {
        minDistance = distance;
        closest = landmark;
      }
    }

    setState(() {
      userPosition = position;
      nearestLandmark = closest;
      nearestDistance = minDistance / 1000;
    });
  }

  Future<void> _openDirections() async {
    final url = Uri.parse(
      'https://www.google.com/maps/dir/?api=1&destination=${nearestLandmark!.lat},${nearestLandmark!.lng}',
    );
    await launchUrl(url, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('أقرب معلم سياحي')),
      body: nearestLandmark == null || userPosition == null
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                // 🗺️ الخريطة
                SizedBox(
                  height: 300,
                  child: GoogleMap(
                    initialCameraPosition: CameraPosition(
                      target: LatLng(
                        nearestLandmark!.lat,
                        nearestLandmark!.lng,
                      ),
                      zoom: 10,
                    ),
                    markers: {
                      Marker(
                        markerId: const MarkerId('landmark'),
                        position: LatLng(
                          nearestLandmark!.lat,
                          nearestLandmark!.lng,
                        ),
                        infoWindow: InfoWindow(title: nearestLandmark!.name),
                      ),
                      Marker(
                        markerId: const MarkerId('user'),
                        position: LatLng(
                          userPosition!.latitude,
                          userPosition!.longitude,
                        ),
                        infoWindow: const InfoWindow(title: 'موقعك الحالي'),
                      ),
                    },
                  ),
                ),

                // 📦 المعلومات
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(
                              Icons.location_on,
                              size: 50,
                              color: Colors.red,
                            ),
                            const SizedBox(height: 10),
                            Text(
                              nearestLandmark!.name,
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              'المسافة: ${nearestDistance!.toStringAsFixed(2)} كم',
                              style: const TextStyle(fontSize: 16),
                            ),
                            const SizedBox(height: 20),

                            // ➡️ زر الاتجاهات
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton.icon(
                                icon: const Icon(Icons.directions),
                                label: const Text('الانتقال إلى الموقع'),
                                style: ElevatedButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 14,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                ),
                                onPressed: _openDirections,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}

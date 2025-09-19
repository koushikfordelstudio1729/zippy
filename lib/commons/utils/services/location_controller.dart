import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:frovo/commons/constants/enums.dart';
import 'location_state.dart';

class LocationController extends StateNotifier<LocationState> {
  LocationController(Ref ref) : super(const LocationState(status: LocationStatus.initial)) {
    _checkLocationPermission();
  }

  Future<void> _checkLocationPermission() async {
    try {
      // Check if location services are enabled
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        state = state.copyWith(status: LocationStatus.serviceDisabled);
        return;
      }

      // Check location permission
      LocationPermission permission = await Geolocator.checkPermission();
      
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          state = state.copyWith(status: LocationStatus.permissionDenied);
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        state = state.copyWith(status: LocationStatus.permissionDeniedForever);
        return;
      }

      // If we get here, permission is granted
      await getCurrentLocation();
    } catch (e) {
      state = state.copyWith(status: LocationStatus.permissionDenied);
    }
  }

  Future<void> getCurrentLocation() async {
    try {
      Position position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
        ),
      );
      
      state = state.copyWith(
        latitude: position.latitude,
        longitude: position.longitude,
        status: LocationStatus.available,
      );
    } catch (e) {
      state = state.copyWith(status: LocationStatus.permissionDenied);
    }
  }

  void requestLocationPermission() {
    _checkLocationPermission();
  }

  void clearLocation() {
    state = const LocationState(status: LocationStatus.initial);
  }

  Future<void> reinitializeLocation() async {
    await _checkLocationPermission();
  }
}
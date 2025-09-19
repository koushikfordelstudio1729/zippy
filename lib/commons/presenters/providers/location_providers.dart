import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../utils/services/location_controller.dart';
import '../../utils/services/location_state.dart';

final locationControllerProvider = StateNotifierProvider<LocationController, LocationState>((ref) {
  return LocationController(ref);
});

final currentLocationProvider = Provider((ref) {
  final locationState = ref.watch(locationControllerProvider);
  if (locationState.latitude != null && locationState.longitude != null) {
    return (locationState.latitude!, locationState.longitude!);
  }
  return null;
});
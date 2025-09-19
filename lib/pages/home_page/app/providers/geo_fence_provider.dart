import 'package:flutter_riverpod/flutter_riverpod.dart';

enum GeofenceStatus {
  unknown,
  inside,
  outside,
  disabled
}

class GeofenceState {
  final GeofenceStatus status;
  final String? message;
  
  const GeofenceState({
    this.status = GeofenceStatus.unknown,
    this.message,
  });
  
  GeofenceState copyWith({
    GeofenceStatus? status,
    String? message,
  }) {
    return GeofenceState(
      status: status ?? this.status,
      message: message ?? this.message,
    );
  }
}

class GeofenceNotifier extends StateNotifier<GeofenceState> {
  GeofenceNotifier() : super(const GeofenceState());
  
  void updateStatus(GeofenceStatus status, {String? message}) {
    state = state.copyWith(status: status, message: message);
  }
}

final geofenceStatusProvider = StateNotifierProvider<GeofenceNotifier, GeofenceState>((ref) {
  return GeofenceNotifier();
});
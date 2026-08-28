import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/available_ride.dart';
import '../repositories/ride_repository.dart';

/// Provider for accessing the RideRepository instance
final rideRepositoryProvider = Provider<RideRepository>((ref) {
  return RideRepository();
});

/// StreamProvider that listens to active rides in Firestore in real time
final availableRidesStreamProvider = StreamProvider<List<AvailableRide>>((ref) {
  ref.keepAlive();

  final repository = ref.watch(rideRepositoryProvider);
  return repository.getAvailableRides();
});

/// StateNotifier to handle searching and filtering rides
class RideSearchNotifier
    extends StateNotifier<AsyncValue<List<AvailableRide>>> {
  final RideRepository _repository;

  RideSearchNotifier(this._repository) : super(const AsyncValue.loading()) {
    fetchAllRides();
  }

  /// Fetch all active rides
  Future<void> fetchAllRides() async {
    state = const AsyncValue.loading();
    try {
      final rides = await _repository.searchRides();
      state = AsyncValue.data(rides);
    } catch (e, stackTrace) {
      state = AsyncValue.error(e, stackTrace);
    }
  }

  /// Search active rides with filters
  Future<void> searchRides({
    String? departureStop,
    String? destinationStop,
  }) async {
    state = const AsyncValue.loading();
    try {
      final filteredRides = await _repository.searchRides(
        departureStop: departureStop,
        destinationStop: destinationStop,
      );
      state = AsyncValue.data(filteredRides);
    } catch (e, stackTrace) {
      state = AsyncValue.error(e, stackTrace);
    }
  }
}

/// Provider for search and filter operations
final rideSearchProvider =
    StateNotifierProvider<RideSearchNotifier, AsyncValue<List<AvailableRide>>>((
      ref,
    ) {
      final repository = ref.watch(rideRepositoryProvider);
      return RideSearchNotifier(repository);
    });

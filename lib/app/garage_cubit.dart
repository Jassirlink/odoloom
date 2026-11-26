import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../core/domain/garage_repository.dart';
import '../core/services/preferences.dart';

final class GarageState extends Equatable {
  const GarageState(this.vehicles, this.activeId, {this.failed = false});

  final List<Vehicle> vehicles;
  final String? activeId;
  final bool failed;

  Vehicle? get active =>
      vehicles.where((vehicle) => vehicle.id == activeId).firstOrNull;

  @override
  List<Object?> get props => [vehicles, activeId, failed];
}

class GarageCubit extends Cubit<GarageState> {
  GarageCubit(this._repository, this._preferences, List<Vehicle> initial)
    : super(
        GarageState(initial, _select(initial, _preferences.activeVehicleId)),
      ) {
    _preferences.addListener(_updateSelection);
    _subscription = _repository.watchVehicles().listen(
      (vehicles) => emit(
        GarageState(vehicles, _select(vehicles, _preferences.activeVehicleId)),
      ),
      onError: (Object _) =>
          emit(GarageState(state.vehicles, state.activeId, failed: true)),
    );
  }

  final GarageRepository _repository;
  final Preferences _preferences;
  late final StreamSubscription<List<Vehicle>> _subscription;

  static String? _select(List<Vehicle> vehicles, String? preference) {
    if (vehicles.any((vehicle) => vehicle.id == preference)) return preference;
    return vehicles.firstOrNull?.id;
  }

  void _updateSelection() {
    emit(
      GarageState(
        state.vehicles,
        _select(state.vehicles, _preferences.activeVehicleId),
        failed: state.failed,
      ),
    );
  }

  Future<void> select(String id) => _preferences.set('activeVehicleId', id);

  @override
  Future<void> close() async {
    _preferences.removeListener(_updateSelection);
    await _subscription.cancel();
    await super.close();
  }
}

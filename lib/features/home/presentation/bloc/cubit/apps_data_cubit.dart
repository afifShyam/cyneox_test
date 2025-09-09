import 'package:cyneox_test/features/home/data/models/app_model.dart';
import 'package:cyneox_test/features/home/domain/repositories/apps_data_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'apps_data_state.dart';
part 'apps_data_cubit.freezed.dart';

class AppsDataCubit extends Cubit<AppsDataState> {
  final AppsDataRepository _appsDataRepository;
  AppsDataCubit(this._appsDataRepository) : super(AppsDataState.initial());

  void loadApps() {
    try {
      final apps = _appsDataRepository.getAppsData();
      emit(AppsDataState.loaded(appdata: apps));
    } catch (e) {
      emit(const AppsDataState.error(error: "Failed to load apps"));
    }
  }
}

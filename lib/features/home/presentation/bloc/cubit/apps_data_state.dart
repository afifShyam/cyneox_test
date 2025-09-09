part of 'apps_data_cubit.dart';

@freezed
sealed class AppsDataState with _$AppsDataState {
  const factory AppsDataState.initial() = _Initial;
  const factory AppsDataState.loaded({required List<AppModel> appdata}) =
      _Loaded;
  const factory AppsDataState.error({required String error}) = _Error;
}

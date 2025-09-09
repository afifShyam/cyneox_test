


import 'package:cyneox_test/features/home/data/data_source/apps_data.dart';
import 'package:cyneox_test/features/home/data/models/app_model.dart';
import 'package:cyneox_test/features/home/domain/repositories/apps_data_repo.dart';


class AppsDataRepoImpl implements AppsDataRepository{
  @override
  List<AppModel> getAppsData() {
    return dummyApps;
  }

}
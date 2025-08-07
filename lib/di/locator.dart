import 'package:study_flow_v1/core/local/hive_storage.dart';
import 'package:study_flow_v1/data/dio/dio_client.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

final GetIt getIt = GetIt.instance;

class ServiceLocator {
  Future<void> servicesLocator() async {
    final storage = GlobalStorageImpl();
    await storage.init();

    // 🟢 Đăng ký GlobalStorage
    getIt.registerSingleton<GlobalStorage>(storage);

    // 🟢 Đăng ký Dio và API Client
    final dio = Dio();
    getIt.registerSingleton<DioClient>(DioClient(dio, getIt<GlobalStorage>()));

    // 🟢 Đăng ký DataSource

    // 🟢 Đăng ký Repository

    // 🟢 Đăng ký UseCase

    // 🟢 Đăng ký Bloc
  }
}

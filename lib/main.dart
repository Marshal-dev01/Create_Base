import 'package:study_flow_v1/app.dart';
import 'package:study_flow_v1/di/locator.dart';
import 'package:study_flow_v1/core/local/hive_storage.dart';
import 'package:study_flow_v1/core/config/environment.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';

ServiceLocator dependencyInjector = ServiceLocator();

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Set environment to development (default)
  Environment.setEnvironment(EnvironmentType.development);

  // Load environment variables
  await Environment.loadEnv();

  await Hive.initFlutter();
  dependencyInjector.servicesLocator();
  await Hive.openBox(GlobalStorageKey.globalStorage);
  await EasyLocalization.ensureInitialized();

  runApp(App(storage: getIt<GlobalStorage>()));
}

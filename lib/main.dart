import 'package:create_base/app.dart';
import 'package:create_base/data/sources/local/global_storage.dart';
import 'package:create_base/di/locator.dart';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

ServiceLocator dependencyInjector = ServiceLocator();
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await dependencyInjector.servicesLocator();
  await EasyLocalization.ensureInitialized();

  runApp(App(
    storage: getIt<GlobalStorage>(),
  ));
}

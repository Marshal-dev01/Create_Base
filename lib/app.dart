import 'package:study_flow_v1/presentation/app/routers/app_router.dart';
import 'package:study_flow_v1/di/locator.dart';
import 'package:study_flow_v1/core/local/hive_storage.dart';
import 'package:study_flow_v1/core/config/environment.dart';
import 'package:study_flow_v1/core/theme/bloc/theme_bloc.dart';
import 'package:study_flow_v1/core/utils/device/web_material_scroll.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class App extends StatelessWidget {
  final GlobalStorage storage;
  const App({super.key, required this.storage});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => ThemeBloc(getIt<GlobalStorage>())),
      ],
      child: ScreenUtilInit(
        designSize: const Size(360, 690),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) {
          return BlocBuilder<ThemeBloc, ThemeState>(
            builder: (context, state) {
              return MaterialApp.router(
                title: Environment.appName,
                // locale: context.locale,
                // supportedLocales: context.supportedLocales,
                // localizationsDelegates: context.localizationDelegates,
                theme: state.appTheme,
                themeMode: ThemeMode.light,
                debugShowCheckedModeBanner: !Environment.isProduction,
                scrollBehavior: MyCustomScrollBehavior(),
                routerDelegate: AppRouter.router.routerDelegate,
                routeInformationParser: AppRouter.router.routeInformationParser,
                routeInformationProvider:
                    AppRouter.router.routeInformationProvider,
              );
            },
          );
        },
      ),
    );
  }
}

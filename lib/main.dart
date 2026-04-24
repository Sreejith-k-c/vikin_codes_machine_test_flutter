import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:vikin_codes_machine_test_flutter/common/constants/app_config.dart';
import 'package:vikin_codes_machine_test_flutter/common/constants/nav_key.dart';
import 'package:vikin_codes_machine_test_flutter/controller/login_screen_provider/login_screen_provider.dart';
import 'package:vikin_codes_machine_test_flutter/controller/profile_screen_provider/profile_screen_provider.dart';
import 'package:vikin_codes_machine_test_flutter/core/injection/injection_io.dart';
import 'package:vikin_codes_machine_test_flutter/core/local_data_helper/local_data_helper.dart';
import 'package:vikin_codes_machine_test_flutter/views/dashboard_screen/dashboard_screen.dart';
import 'package:vikin_codes_machine_test_flutter/views/filter_screen/filter_screen.dart';
import 'package:vikin_codes_machine_test_flutter/views/login_screen/login_screen.dart';
import 'package:vikin_codes_machine_test_flutter/views/profile_screen/profile_screen.dart';
import 'package:vikin_codes_machine_test_flutter/views/sale_list_screen/sale_list_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await LocalDataHelper.init();

  InjectionIO injectionIO = InjectionIO();
  injectionIO.initialize();

  String savedToken = LocalDataHelper.getString(AppConfig.accessToken) ?? "";

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => LoginScreenProvider()),
        ChangeNotifierProvider(create: (_) => ProfileScreenProvider()),
      ],
      child: MyApp(
        initialRoute: savedToken.isNotEmpty
            ? DashboardScreen.routeName
            : LoginScreen.routeName,
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  final String initialRoute;

  const MyApp({super.key, required this.initialRoute});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      navigatorKey: navigatorKey,

      initialRoute: initialRoute,

      onGenerateRoute: (settings) {
        Widget page;

        switch (settings.name) {
          case LoginScreen.routeName:
            page = const LoginScreen();
            break;

          case DashboardScreen.routeName:
            page = const DashboardScreen();
            break;

          case ProfileScreen.routeName:
            page = const ProfileScreen();
            break;

          case SalesListScreen.routeName:
            page = const SalesListScreen();
            break;

          case FilterScreen.routeName:
            page = const FilterScreen();
            break;

          default:
            page = const LoginScreen();
        }

        return PageRouteBuilder(
          settings: settings,
          pageBuilder: (_, _, _) => page,
          transitionDuration: const Duration(milliseconds: 400),
          transitionsBuilder: (_, animation, _, child) {
            return FadeTransition(opacity: animation, child: child);
          },
        );
      },
    );
  }
}

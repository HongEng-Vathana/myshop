import 'package:get/get.dart';
import 'package:myshop/core/router/app_routes.dart';
import 'package:myshop/core/widgets/main_binding.dart';
import 'package:myshop/core/widgets/main_shell.dart';
import 'package:myshop/features/splash/presentation/pages/splash_page.dart';

class AppPages {
  AppPages._();

  static final pages = <GetPage>[
    GetPage(name: AppRoutes.splash, page: () => const SplashPage()),
    GetPage(
      name: AppRoutes.main,
      page: () => const MainShell(),
      binding: MainBinding(),
    ),
  ];
}

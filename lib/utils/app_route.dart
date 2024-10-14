import 'package:get/get.dart';
import '../views/auth/login_binding.dart';
import '../views/auth/login_page.dart';
import '../views/home/home_binding.dart';
import '../views/home/home_page.dart';
import '../views/order/order_binding.dart';
import '../views/order/order_page.dart';

class AppRoute {
  AppRoute._();
  static final mainRoute = [
    GetPage(
      name: RoutesName.home,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: RoutesName.login,
      page: () => const LoginView(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: RoutesName.order,
      page: () => const OrderView(),
      binding: OrderBinding(),
    ),
  ];
}

class RoutesName {
  static const String home = '/home';
  static const String login = '/login';
  static const String order = '/order';
}

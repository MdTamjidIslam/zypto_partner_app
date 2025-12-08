import 'package:get/get.dart';

import '../modules/bottom_navpage/bindings/bottom_navpage_binding.dart';
import '../modules/bottom_navpage/views/bottom_navpage_view.dart';
import '../modules/help_support/bindings/help_support_binding.dart';
import '../modules/help_support/views/help_support_view.dart';
import '../modules/home/bindings/home_binding.dart';
import '../modules/home/views/home_view.dart';
import '../modules/logi_page/bindings/logi_page_binding.dart';
import '../modules/logi_page/views/logi_page_view.dart';
import '../modules/menu_page/bindings/menu_page_binding.dart';
import '../modules/menu_page/views/menu_page_view.dart';
import '../modules/more_page/bindings/more_page_binding.dart';
import '../modules/more_page/views/more_page_view.dart';
import '../modules/notification/bindings/notification_binding.dart';
import '../modules/notification/views/notification_view.dart';
import '../modules/order_detail/bindings/order_detail_binding.dart';
import '../modules/order_detail/views/order_detail_view.dart';
import '../modules/orders/bindings/orders_binding.dart';
import '../modules/orders/views/orders_view.dart';
import '../modules/overview_page/bindings/overview_page_binding.dart';
import '../modules/overview_page/views/overview_page_view.dart';
import '../modules/payment_earning/bindings/payment_earning_binding.dart';
import '../modules/payment_earning/views/payment_earning_view.dart';
import '../modules/profile_document/bindings/profile_document_binding.dart';
import '../modules/profile_document/views/profile_document_view.dart';
import '../modules/settings/bindings/settings_binding.dart';
import '../modules/settings/views/settings_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.LOGI_PAGE;

  static final routes = [
    GetPage(
      name: _Paths.HOME,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: _Paths.BOTTOM_NAVPAGE,
      page: () => const BottomNavpageView(),
      binding: BottomNavpageBinding(),
    ),
    GetPage(
      name: _Paths.ORDERS,
      page: () => const OrdersView(),
      binding: OrdersBinding(),
    ),
    GetPage(
      name: _Paths.MENU_PAGE,
      page: () => const MenuPageView(),
      binding: MenuPageBinding(),
    ),
    GetPage(
      name: _Paths.OVERVIEW_PAGE,
      page: () => const OverviewPageView(),
      binding: OverviewPageBinding(),
    ),
    GetPage(
      name: _Paths.MORE_PAGE,
      page: () => const MorePageView(),
      binding: MorePageBinding(),
    ),
    GetPage(
      name: _Paths.ORDER_DETAIL,
      page: () => const OrderDetailView(),
      binding: OrderDetailBinding(),
    ),
    GetPage(
      name: _Paths.PROFILE_DOCUMENT,
      page: () => const ProfileDocumentView(),
      binding: ProfileDocumentBinding(),
    ),
    GetPage(
      name: _Paths.PAYMENT_EARNING,
      page: () => const PaymentEarningView(),
      binding: PaymentEarningBinding(),
    ),
    GetPage(
      name: _Paths.NOTIFICATION,
      page: () => const NotificationView(),
      binding: NotificationBinding(),
    ),
    GetPage(
      name: _Paths.SETTINGS,
      page: () => const SettingsView(),
      binding: SettingsBinding(),
    ),
    GetPage(
      name: _Paths.HELP_SUPPORT,
      page: () => const HelpSupportView(),
      binding: HelpSupportBinding(),
    ),
    GetPage(
      name: _Paths.LOGI_PAGE,
      page: () => const LogiPageView(),
      binding: LogiPageBinding(),
    ),
  ];
}

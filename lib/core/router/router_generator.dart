import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:taskora_provider/core/router/routes.dart';
import 'package:taskora_provider/features/auth/login/presentation/pages/login_view.dart';
import 'package:taskora_provider/features/auth/register/presentation/pages/register_view.dart';
import 'package:taskora_provider/features/auth/verify_account/presentation/pages/verify_account_view.dart';
import 'package:taskora_provider/features/main/settings/presentation/views/about_app_view.dart';
import 'package:taskora_provider/features/main/settings/presentation/views/privacy_policy_view.dart';
import 'package:taskora_provider/features/main/settings/presentation/views/technical_support_view.dart';
import 'package:taskora_provider/features/main/wallet/presentation/views/send_money_view.dart';
import 'package:taskora_provider/features/nav_bar/nav_bar.dart';
import 'package:taskora_provider/features/order_details/presentation/views/order_details_view.dart';
import 'package:taskora_provider/main_view.dart';
import 'package:universal_platform/universal_platform.dart';

class AppRouters {
  static Route? routeGenerator(RouteSettings settings) {
    final isIOS = UniversalPlatform.isIOS;
    switch (settings.name) {
      case Routes.mainView:
        return _buildRoute(const MainView(), isIOS, settings);
      case Routes.login:
        return _buildRoute(const LoginView(), isIOS, settings);
      case Routes.register:
        return _buildRoute(const RegisterView(), isIOS, settings);
      case Routes.verifyAccount:
        return _buildRoute(const VerifyAccountView(), isIOS, settings);
      case Routes.navBar:
        return _buildRoute(const NavBar(), isIOS, settings);
      case Routes.aboutApp:
        return _buildRoute(const AboutAppView(), isIOS, settings);
      case Routes.privacyPolicy:
        return _buildRoute(const PrivacyPolicyView(), isIOS, settings);
      case Routes.technicalSupport:
        return _buildRoute(const TechnicalSupportView(), isIOS, settings);
      case Routes.sendMoney:
        return _buildRoute(const SendMoneyView(), isIOS, settings);
      case Routes.orderDetails:
        return _buildRoute(const OrderDetailsView(), isIOS, settings);

      default:
        return null;
    }
  }

  static Route<dynamic> _buildRoute(
    Widget widget,
    bool isIOS,
    RouteSettings settings,
  ) {
    return isIOS
        ? CupertinoPageRoute(
            builder: (BuildContext context) => widget,
            settings: settings,
          )
        : MaterialPageRoute(
            builder: (BuildContext context) => widget,
            settings: settings,
          );
  }
}

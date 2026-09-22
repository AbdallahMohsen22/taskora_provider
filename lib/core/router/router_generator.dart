import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora_provider/core/dependency_injection/injector.dart';
import 'package:taskora_provider/core/router/route_arguments.dart';
import 'package:taskora_provider/core/router/routes.dart';
import 'package:taskora_provider/core/shared/cubits/user_cubit/user_cubit.dart';
import 'package:taskora_provider/features/auth/login/presentation/pages/login_view.dart';
import 'package:taskora_provider/features/auth/profile/data/repositories/profile_repository.dart';
import 'package:taskora_provider/features/auth/profile/presentation/cubits/update_profile_cubit.dart';
import 'package:taskora_provider/features/auth/profile/presentation/profile_view.dart';
import 'package:taskora_provider/features/auth/register/presentation/pages/register_view.dart';
import 'package:taskora_provider/features/auth/verify_account/presentation/cubits/resend_otp_cubit.dart';
import 'package:taskora_provider/features/auth/verify_account/presentation/cubits/verify_account_cubit.dart';
import 'package:taskora_provider/features/auth/verify_account/presentation/pages/verify_account_view.dart';
import 'package:taskora_provider/features/location/presentation/cubits/add_location/add_location_cubit.dart';
import 'package:taskora_provider/features/location/presentation/views/add_new_location_view.dart';
import 'package:taskora_provider/features/location/presentation/cubits/location_list/location_list_cubit.dart';
import 'package:taskora_provider/features/location/presentation/views/locations_list_view.dart';
import 'package:taskora_provider/features/location/presentation/views/select_location_view.dart';
import 'package:taskora_provider/features/location/presentation/views/view_location_on_map_view.dart';
import 'package:taskora_provider/features/main/orders/data/models/get_all_orders_response_model.dart';
import 'package:taskora_provider/features/main/settings/presentation/views/about_app_view.dart';
import 'package:taskora_provider/features/main/settings/presentation/views/privacy_policy_view.dart';
import 'package:taskora_provider/features/main/settings/presentation/views/technical_support_view.dart';
import 'package:taskora_provider/features/main/wallet/presentation/views/send_money_view.dart';
import 'package:taskora_provider/features/nav_bar/nav_bar.dart';
import 'package:taskora_provider/features/notifications/presentation/views/notifications_view.dart';
import 'package:taskora_provider/features/order_details/presentation/cubits/order_details_cubit.dart';
import 'package:taskora_provider/features/order_details/presentation/views/order_details_view.dart';
import 'package:taskora_provider/features/pages/presentation/cubits/about_cubit.dart';
import 'package:taskora_provider/features/pages/presentation/cubits/contact_us_cubit.dart';
import 'package:taskora_provider/features/pages/presentation/cubits/privacy_policy_cubit.dart';
import 'package:taskora_provider/features/auth/change_password/presentation/cubits/change_password_cubit.dart';
import 'package:taskora_provider/features/auth/change_password/presentation/pages/change_password_view.dart';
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
      case Routes.changePass:
        return _buildRoute(
          BlocProvider(
            create: (context) => di<ChangePasswordCubit>(),
            child: const ChangePasswordView(),
          ),
          isIOS,
          settings,
        );
      case Routes.register:
        return _buildRoute(const RegisterView(), isIOS, settings);
      case Routes.profilePage:
        return _buildRoute(
          Builder(
            builder: (context) {
              // Get UserCubit from parent context if available
              UserCubit? userCubit;
              try {
                userCubit = UserCubit.get(context);
              } catch (_) {
                // UserCubit not in context, will create new one
              }

              return MultiBlocProvider(
                providers: [
                  if (userCubit != null)
                    BlocProvider.value(value: userCubit)
                  else
                    BlocProvider(create: (context) => di<UserCubit>()),
                  BlocProvider(
                    create: (context) => UpdateProfileCubit(
                      di<ProfileRepository>(),
                      userCubit ?? context.read<UserCubit>(),
                    ),
                  ),
                ],
                child: const ProfileView(),
              );
            },
          ),
          isIOS,
          settings,
        );
      case Routes.verifyAccount:
        final phoneNumber = settings.arguments as String? ?? '';
        return _buildRoute(
          MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (context) => di<VerifyAccountCubit>(),
              ),
              BlocProvider(
                create: (context) => di<ResendOtpCubit>(),
              ),
            ],
            child: VerifyAccountView(phoneNumber: phoneNumber),
          ),
          isIOS,
          settings,
        );
      case Routes.viewLocationOnMap:
        return _buildRoute(const ViewLocationOnMapView(), isIOS, settings);
      case Routes.locationsListView:
        return _buildRoute(
          BlocProvider(
            create: (context) => LocationListCubit()..loadLocations(),
            child: const LocationsListView(),
          ),
          isIOS,
          settings,
        );
      case Routes.selectLocationView:
        return _buildRoute(const SelectLocationView(), isIOS, settings);
      case Routes.navBar:
        return _buildRoute(const NavBar(), isIOS, settings);
      case Routes.addNewLocation:
        return _buildRoute(
          BlocProvider(
            create: (context) => di<AddLocationCubit>(),
            child: const AddNewLocationView(),
          ),
          isIOS,
          settings,
        );

      case Routes.aboutApp:
        return _buildRoute(
          BlocProvider(
            create: (context) => di<AboutCubit>()..getAboutApp(),
            child: const AboutAppView(),
          ),
          isIOS,
          settings,
        );

      case Routes.privacyPolicy:
        return _buildRoute(
          BlocProvider(
            create: (context) => di<PrivacyPolicyCubit>()..getPrivacyPolicy(),
            child: const PrivacyPolicyView(),
          ),
          isIOS,
          settings,
        );

      case Routes.technicalSupport:
        return _buildRoute(
          BlocProvider(
            create: (context) => di<ContactUsCubit>()..getContactUs(),
            child: const TechnicalSupportView(),
          ),
          isIOS,
          settings,
        );

      case Routes.sendMoney:
        return _buildRoute(const SendMoneyView(), isIOS, settings);

      case Routes.notifications:
        return _buildRoute(const NotificationsView(), isIOS, settings);
      case Routes.orderDetails:
        // Handle OrderDetailsArgs (with customer data), and plain int/String
        // orderId (e.g. from push notifications, which have no customer data)
        int? orderId;
        OrderUser? customer;
        final args = settings.arguments;
        if (args is OrderDetailsArgs) {
          orderId = args.orderId;
          customer = args.user;
        } else if (args is int) {
          orderId = args;
        } else if (args is String) {
          orderId = int.tryParse(args);
        } else {
          orderId = args as int?;
        }

        if (orderId == null) {
          return null;
        }

        final finalOrderId = orderId;
        return _buildRoute(
          BlocProvider(
            create: (context) =>
                di<OrderDetailsCubit>()..getOrderDetails(finalOrderId),
            child: OrderDetailsView(
              orderId: finalOrderId,
              customer: customer,
            ),
          ),
          isIOS,
          settings,
        );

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

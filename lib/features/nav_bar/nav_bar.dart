import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:taskora_provider/core/dependency_injection/injector.dart';
import 'package:taskora_provider/core/extensions/context_extensions.dart';
import 'package:taskora_provider/core/shared/cubits/user_cubit/user_cubit.dart';
import 'package:taskora_provider/core/shared/widgets/default_dialog.dart';
import 'package:taskora_provider/features/main/home/presentation/views/home_view.dart';
import 'package:taskora_provider/features/main/orders/presentation/cubits/orders_cubit.dart';
import 'package:taskora_provider/features/main/orders/presentation/views/orders_view.dart';
import 'package:taskora_provider/features/main/settings/presentation/views/settings_view.dart';
import 'package:taskora_provider/features/main/wallet/presentation/views/wallet_view.dart';
import 'package:taskora_provider/generated/assets.dart';

class NavBar extends StatefulWidget {
  const NavBar({super.key});

  @override
  State<NavBar> createState() => _NavBarState();
}

class _NavBarState extends State<NavBar> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
    // If settings tab is selected, refresh user data
    if (index == 3) {
      // Settings tab index is 3
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          try {
            context.read<UserCubit>().loadUser();
          } catch (e) {
            // Silently handle errors
          }
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (shouldClose, value) async {
        shouldClose =
            await showDialog<bool>(
              context: context,
              builder: (context) => DefaultAlertDialog(
                title: context.tr.areYouSureYouWantToCloseTheApp,
                btn1: context.tr.common_yes,
                btn2: context.tr.common_no,
                onPressed1: () {
                  context.pop(true);
                  SystemNavigator.pop();
                },
                onPressed2: () => context.pop(false),
              ),
            ) ??
            false;
      },
      child: MultiBlocProvider(
        providers: [
          BlocProvider.value(value: di<OrdersCubit>()..loadOrders()),
          BlocProvider.value(value: di<UserCubit>()),
        ],
        child: Scaffold(
          body: Center(
            child: IndexedStack(
              index: _selectedIndex,
              children: const [
                HomeView(),
                OrdersView(),
                WalletView(),
                SettingsView(),
              ],
            ),
          ),
          bottomNavigationBar: BottomNavigationBar(
            items: [
              BottomNavigationBarItem(
                icon: SvgPicture.asset(Assets.svgsInactiveHome),
                activeIcon: SvgPicture.asset(Assets.svgsActiveHome),
                label: context.tr.home,
              ),
              BottomNavigationBarItem(
                icon: SvgPicture.asset(Assets.svgsInactiveRequests),
                activeIcon: SvgPicture.asset(Assets.svgsActiveRequests),
                label: context.tr.requests,
              ),
              BottomNavigationBarItem(
                icon: SvgPicture.asset(Assets.svgsInactiveWallet),
                activeIcon: SvgPicture.asset(Assets.svgsActiveWallet),
                label: context.tr.wallet,
              ),
              BottomNavigationBarItem(
                icon: SvgPicture.asset(Assets.svgsInactiveSettings),
                activeIcon: SvgPicture.asset(Assets.svgsActiveSettings),
                label: context.tr.settings,
              ),
            ],
            currentIndex: _selectedIndex,
            onTap: _onItemTapped,
          ),
        ),
      ),
    );
  }
}

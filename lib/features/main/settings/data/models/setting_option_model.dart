import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora_provider/core/database/user_cache_service.dart';
import 'package:taskora_provider/core/dependency_injection/injector.dart';
import 'package:taskora_provider/core/extensions/context_extensions.dart';
import 'package:taskora_provider/core/helpers/cache_helper.dart';
import 'package:taskora_provider/core/router/routes.dart';
import 'package:taskora_provider/core/shared/cubits/language_cubit/language_cubit.dart';
import 'package:taskora_provider/core/shared/cubits/user_cubit/user_cubit.dart';
import 'package:taskora_provider/core/shared/widgets/app_dialog.dart';
import 'package:taskora_provider/core/utils/logger.dart';
import 'package:taskora_provider/features/auth/profile/data/repositories/profile_repository.dart';

class SettingOption {
  const SettingOption({required this.title, required this.onTap});

  final String title;
  final VoidCallback onTap;
}

List<SettingOption> getSettingsOptions(BuildContext context) => [
  SettingOption(
    title: context.tr.account_settings,
    onTap: () async {
      // Navigate to profile and wait for result
      final result = await context.pushNamed(Routes.profilePage);
      // If profile was updated, reload user data
      if (result == true && context.mounted) {
        context.read<UserCubit>().loadUser();
      }
    },
  ),
  SettingOption(
    title: context.tr.changePassword,
    onTap: () => context.pushNamed(Routes.changePass),
  ),
  //SettingOption(title: context.tr.personal_details, onTap: () {}),
  SettingOption(
    title: context.tr.technical_support,
    onTap: () => context.pushNamed(Routes.technicalSupport),
  ),
  SettingOption(
    title: context.tr.privacyPolicy,
    onTap: () => context.pushNamed(Routes.privacyPolicy),
  ),
  //SettingOption(title: context.tr.terms_of_use, onTap: () {}),
  SettingOption(
    title: context.tr.about_app,
    onTap: () => context.pushNamed(Routes.aboutApp),
  ),
  //SettingOption(title: context.tr.alerts, onTap: () {}),
  //SettingOption(title: context.tr.updates, onTap: () {}),
  SettingOption(
    title: context.tr.change_language,
    onTap: () => context.read<LanguageCubit>().toggleLanguage(),
  ),
  SettingOption(
    title: context.tr.logout,
    onTap: () async {
      final confirm = await AppDialog.confirm(
        context: context,
        title: context.tr.logout,
        message: context.tr.are_you_sure_you_want_to_logout,
        confirmLabel: context.tr.logout,
        icon: Icons.logout_rounded,
        isDestructive: true,
      );

      if (confirm != true || !context.mounted) return;

      final navigator = Navigator.of(context);
      // Clear secure storage (tokens), shared prefs and cached user data
      await CacheHelper.clearAllSecuredData();
      await CacheHelper.clearData();
      await UserCacheService.clearAll();

      if (!navigator.mounted) return;
      await navigator.pushNamedAndRemoveUntil(
        Routes.login,
        (route) => false,
      );
    },
  ),
  SettingOption(
    title:
        context.tr.deleteAccount, // Update to localization if available later
    onTap: () async {
      final confirm = await AppDialog.confirm(
        context: context,
        title: context.tr.deleteAccount,
        message: context.tr.deleteAccountDescription,
        confirmLabel: context.tr.common_delete,
        icon: Icons.person_remove_outlined,
        isDestructive: true,
      );

      if (confirm == true && context.mounted) {
        final navigator = Navigator.of(context);

        try {
          await di<ProfileRepository>().deleteAccount();
        } catch (e) {
          logE('Failed to delete account: $e');
          if (context.mounted) {
            context.defaultSnackBar(
              title: context.tr.error,
              description: context.tr.failed_to_update_order,
            );
          }
          return;
        }

        // Account deleted on the backend - now clear all local storage
        await CacheHelper.clearAllSecuredData();
        await CacheHelper.clearData();
        await UserCacheService.clearAll();

        if (navigator.mounted) {
          await navigator.pushNamedAndRemoveUntil(
            Routes.login,
            (route) => false,
          );
        }
      }
    },
  ),
];

import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:taskora_provider/core/constants/api_constants.dart';
import 'package:taskora_provider/core/extensions/context_extensions.dart';
import 'package:taskora_provider/core/shared/cubits/user_cubit/user_cubit.dart';
import 'package:taskora_provider/core/shared/cubits/user_cubit/user_state.dart';
import 'package:taskora_provider/core/shared/widgets/custom_form_field.dart';
import 'package:taskora_provider/core/shared/widgets/gaps.dart';
import 'package:taskora_provider/core/theme/app_colors.dart';
import 'package:taskora_provider/core/theme/app_text_styles.dart';
import 'package:taskora_provider/core/utils/dimensions.dart';
import 'package:taskora_provider/features/auth/profile/data/models/update_profile_request_model.dart';
import 'package:taskora_provider/features/auth/profile/presentation/cubits/update_profile_cubit.dart';
import 'package:taskora_provider/features/auth/profile/presentation/cubits/update_profile_state.dart';
import 'package:toastification/toastification.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  File? _selectedAvatar;
  String? _currentAvatarUrl;

  final ImagePicker _imagePicker = ImagePicker();

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    try {
      final XFile? image = await _imagePicker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
      );

      if (image != null) {
        setState(() {
          _selectedAvatar = File(image.path);
          _currentAvatarUrl = null; // Clear URL when new image is selected
        });
      }
    } catch (e) {
      if (mounted) {
        context.defaultSnackBar(
          title: context.tr.error,
          description: 'Failed to pick image: $e',
          type: ToastificationType.error,
        );
      }
    }
  }

  void _loadUserData(UserCubit userCubit) {
    userCubit.state.whenOrNull(
      loaded: (user) {
        _firstNameController.text = user.firstName ?? '';
        _lastNameController.text = user.lastName ?? '';
        _emailController.text = user.email ?? '';
        _phoneController.text = user.phone ?? '';
        _currentAvatarUrl = user.avatar;
      },
    );
  }

  Future<void> _updateProfile(UpdateProfileCubit cubit) async {
    final request = UpdateProfileRequestModel(
      firstName: _firstNameController.text.trim(),
      lastName: _lastNameController.text.trim(),
      email: _emailController.text.trim(),
      phone: _phoneController.text.trim(),
      avatar: _selectedAvatar,
    );

    await cubit.updateProfile(request);
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: true,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) {
          // Reload user data when navigating back (device back button or app bar)
          // This ensures SettingsView shows updated data
          try {
            await context.read<UserCubit>().loadUser();
          } catch (e) {
            // Silently handle errors
          }
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(context.tr.personal_details),
        ),
      body: BlocConsumer<UpdateProfileCubit, UpdateProfileState>(
        listener: (context, state) {
          state.whenOrNull(
            success: (message) async {
              // UpdateUser is already called in UpdateProfileCubit
              // Reload user data to ensure cache is fresh
              await context.read<UserCubit>().loadUser();
              
              context.defaultSnackBar(
                title: context.tr.success,
                description: message,
                type: ToastificationType.success,
              );
              
              // Pop back to settings after a small delay to ensure state is updated
              await Future.delayed(const Duration(milliseconds: 100));
              if (context.mounted) {
                Navigator.of(context).pop(true);
              }
            },
            error: (message) {
              context.defaultSnackBar(
                title: context.tr.error,
                description: message,
                type: ToastificationType.error,
              );
            },
          );
        },
        builder: (context, updateState) {
          return BlocBuilder<UserCubit, UserState>(
            builder: (context, userState) {
              // Load user data when state is loaded
              userState.whenOrNull(
                loaded: (_) {
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    final userCubit = context.read<UserCubit>();
                    if (_firstNameController.text.isEmpty) {
                      _loadUserData(userCubit);
                    }
                  });
                },
              );

              final isLoading = updateState.maybeWhen(
                loading: () => true,
                orElse: () => false,
              );

              return SingleChildScrollView(
                padding: EdgeInsets.all(Dimensions.p16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    hGap20,
                    // Avatar Section
                    GestureDetector(
                      onTap: _pickImage,
                      child: Stack(
                        children: [
                          Container(
                            width: 120.w,
                            height: 120.w,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: AppColors.primary,
                                width: 2,
                              ),
                            ),
                            child: ClipOval(
                              child: _selectedAvatar != null
                                  ? Image.file(
                                      _selectedAvatar!,
                                      fit: BoxFit.cover,
                                    )
                                  : _currentAvatarUrl != null &&
                                          _currentAvatarUrl!.isNotEmpty
                                      ? CachedNetworkImage(
                                          imageUrl:
                                              '${ApiConstants.imageUrl}$_currentAvatarUrl',
                                          fit: BoxFit.cover,
                                          placeholder: (context, url) =>
                                              Container(
                                            color: AppColors.grey.shade200,
                                            child: const Center(
                                              child:
                                                  CircularProgressIndicator(),
                                            ),
                                          ),
                                          errorWidget: (context, url, error) =>
                                              Icon(
                                            Icons.person,
                                            size: 60.w,
                                            color: AppColors.grey.shade400,
                                          ),
                                        )
                                      : Container(
                                          color: AppColors.grey.shade200,
                                          child: Icon(
                                            Icons.person,
                                            size: 60.w,
                                            color: AppColors.grey.shade400,
                                          ),
                                        ),
                            ),
                          ),
                          Positioned(
                            bottom: 0,
                            right: 0,
                            child: Container(
                              width: 36.w,
                              height: 36.w,
                              decoration: BoxDecoration(
                                color: AppColors.primary,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: AppColors.white,
                                  width: 2,
                                ),
                              ),
                              child: Icon(
                                Icons.camera_alt,
                                size: 20.w,
                                color: AppColors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    hGap30,
                    // Form Fields
                    CustomFormField(
                      controller: _firstNameController,
                      stream: const Stream.empty(),
                      onChanged: (_) {},
                      label: context.tr.firstName,
                      keyboardType: TextInputType.name,
                      nextAction: TextInputAction.next,
                    ),
                    hGap15,
                    CustomFormField(
                      controller: _lastNameController,
                      stream: const Stream.empty(),
                      onChanged: (_) {},
                      label: context.tr.lastName,
                      keyboardType: TextInputType.name,
                      nextAction: TextInputAction.next,
                    ),
                    hGap15,
                    CustomFormField(
                      controller: _emailController,
                      stream: const Stream.empty(),
                      onChanged: (_) {},
                      label: context.tr.email,
                      keyboardType: TextInputType.emailAddress,
                      nextAction: TextInputAction.next,
                    ),
                    hGap15,
                    CustomFormField(
                      controller: _phoneController,
                      stream: const Stream.empty(),
                      onChanged: (_) {},
                      label: context.tr.phoneNumber,
                      keyboardType: TextInputType.phone,
                      nextAction: TextInputAction.done,
                    ),
                    hGap35,
                    // Update Button
                    if (isLoading) const CircularProgressIndicator() else ElevatedButton(
                      onPressed: isLoading
                          ? null
                          : () => _updateProfile(
                        context.read<UpdateProfileCubit>(),
                      ),
                      style: ElevatedButton.styleFrom(
                        elevation: 0,
                        side: const BorderSide(color: AppColors.successGreen),
                        backgroundColor: AppColors.white,
                        foregroundColor: AppColors.successGreen,
                      ),
                      child: Text(
                        context.tr.update,
                        style: CustomTextStyle.kTextStyleF14.copyWith(
                          color: AppColors.successGreen,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    hGap20,
                  ],
                ),
              );
            },
          );
        },
      ),
      ),
    );
  }
}

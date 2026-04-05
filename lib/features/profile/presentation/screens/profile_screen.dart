import 'package:crypto_tarde/core/services/locator/get_it_locator.dart';
import 'package:crypto_tarde/features/profile/presentation/cubits/profile_cubit.dart';
import 'package:crypto_tarde/features/profile/presentation/cubits/profile_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/widgets/custom_action_tile.dart';
import '../../../../core/routes/app_router.dart';
import '../../../../core/widgets/custom_button.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<ProfileCubit>()..loadUserProfile(),
      child: const ProfileView(),
    );
  }
}

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<ProfileCubit, ProfileState>(
      listener: (context, state) {
        if (state.status == ProfileStatus.loggedOut) {
          context.go(AppRouter.auth);
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.darkBackground,
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: const Color(0xFF1E282E),
          elevation: 0,
          title: const Text(
            AppStrings.profile,
            style: TextStyle(
              color: AppColors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.settings_outlined, color: AppColors.white),
              onPressed: () => context.push(AppRouter.settings),
            ),
          ],
        ),
        body: BlocBuilder<ProfileCubit, ProfileState>(
          builder: (context, state) {
            return Column(
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.only(bottom: 32.0, top: 16.0),
                  decoration: const BoxDecoration(
                    color: Color(0xFF1E282E),
                  ),
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: LinearGradient(
                            colors: [
                              AppColors.primary,
                              Colors.blueAccent.withValues(alpha: 0.5)
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                        ),
                        child: const CircleAvatar(
                          radius: 45,
                          backgroundColor: Colors.white,
                          child:
                              Icon(Icons.person, size: 50, color: Colors.grey),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        state.identifier,
                        style: const TextStyle(
                          color: AppColors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: ListView(
                    children: [
                      CustomActionTile(
                        title: state.method == 'email'
                            ? AppStrings.email
                            : AppStrings.mobileNumber,
                        trailingText: state.identifier,
                        onTap: () {},
                      ),
                      CustomActionTile(
                        title: AppStrings.password,
                        trailingText: state.password,
                        onTap: () {},
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: CustomButton(
                    width: double.infinity,
                    text: AppStrings.logout,
                    onPressed: () {
                      context.read<ProfileCubit>().logout();
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

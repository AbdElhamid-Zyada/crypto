import 'package:crypto_tarde/core/services/locator/get_it_locator.dart';
import 'package:crypto_tarde/features/settings/presentation/cubits/settings_cubit.dart';
import 'package:crypto_tarde/features/settings/presentation/cubits/settings_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/widgets/custom_action_tile.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<SettingsCubit>(),
      child: const SettingsView(),
    );
  }
}

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      appBar: AppBar(
        backgroundColor: AppColors.darkBackground,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.white),
          onPressed: () => context.pop(),
        ),
        title: const Text(
          AppStrings.settings,
          style: TextStyle(
            color: AppColors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: BlocBuilder<SettingsCubit, SettingsState>(
        builder: (context, state) {
          return ListView(
            padding: const EdgeInsets.only(top: 16.0),
            children: [
              CustomActionTile(
                title: AppStrings.language,
                trailingText: state.language,
                leadingIcon: Icons.language,
                onTap: () {
                  context.read<SettingsCubit>().changeLanguage('Spanish');
                },
              ),
              CustomActionTile(
                title: AppStrings.currency,
                trailingText: state.currency,
                leadingIcon: Icons.monetization_on_outlined,
                onTap: () {
                  context.read<SettingsCubit>().changeCurrency('EUR');
                },
              ),
              CustomActionTile(
                title: AppStrings.appearance,
                trailingText: state.appearance,
                leadingIcon: Icons.dark_mode_outlined,
                onTap: () {
                  context.read<SettingsCubit>().changeAppearance('Dark Mode');
                },
              ),
              CustomActionTile(
                title: AppStrings.preference,
                trailingText: state.preference,
                leadingIcon: Icons.tune,
                onTap: () {},
              ),
              CustomActionTile(
                title: AppStrings.aboutUs,
                trailingText: state.appVersion,
                leadingIcon: Icons.people_outline,
                onTap: () {},
              ),
            ],
          );
        },
      ),
    );
  }
}

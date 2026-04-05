import 'package:crypto_tarde/core/services/locator/get_it_locator.dart';
import 'package:crypto_tarde/features/notifications/presentation/cubits/notifications_cubit.dart';
import 'package:crypto_tarde/features/notifications/presentation/cubits/notifications_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/custom_app_bar.dart';
import '../widgets/notification_tile.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<NotificationsCubit>()..fetchNotifications(),
      child: const NotificationsView(),
    );
  }
}

class NotificationsView extends StatelessWidget {
  const NotificationsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      body: SafeArea(
        child: Column(
          children: [
            const CustomAppBar(),
            _buildSectionHeader(context),
            Expanded(
              child: BlocBuilder<NotificationsCubit, NotificationsState>(
                builder: (context, state) {
                  if (state.status == NotificationsStatus.loading) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (state.status == NotificationsStatus.failure) {
                    return Center(
                        child: Text(state.errorMessage ?? 'Error',
                            style: const TextStyle(color: Colors.white)));
                  }

                  if (state.notifications.isEmpty) {
                    return const Center(
                        child: Text('No notifications.',
                            style: TextStyle(color: AppColors.grey)));
                  }

                  return ListView.builder(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 24.0, vertical: 8.0),
                    itemCount: state.notifications.length,
                    itemBuilder: (context, index) {
                      return NotificationTile(
                          notification: state.notifications[index]);
                    },
                  );
                },
              ),
            ),
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            'Notifications',
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          Row(
            children: [
              TextButton(
                onPressed: () {
                  context.read<NotificationsCubit>().markAllAsRead();
                },
                child: const Text(
                  'Mark Read All',
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 14,
                  ),
                ),
              ),
              IconButton(
                icon: SvgPicture.asset(
                  'assets/images/svg/filter.svg',
                  colorFilter: const ColorFilter.mode(
                    AppColors.textSecondary,
                    BlendMode.srcIn,
                  ),
                  width: 20,
                  height: 20,
                ),
                onPressed: () {},
              ),
            ],
          ),
        ],
      ),
    );
  }
}

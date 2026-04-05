import 'package:crypto_tarde/features/notifications/domain/models/notification_model.dart';
import 'package:crypto_tarde/features/notifications/presentation/cubits/notifications_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NotificationsCubit extends Cubit<NotificationsState> {
  NotificationsCubit() : super(const NotificationsState());

  void fetchNotifications() async {
    emit(state.copyWith(status: NotificationsStatus.loading));

    await Future.delayed(const Duration(seconds: 1));

    final mockNotifications = [
      NotificationItemModel(
        title: 'Withdrawal Successful',
        message:
            'You have successfully withdrawn 1.5 BTC to your external wallet.',
        type: NotificationType.success,
      ),
      NotificationItemModel(
        title: 'System Update',
        message: 'We will be undergoing scheduled maintenance at 2:00 AM UTC.',
        type: NotificationType.warning,
      ),
      NotificationItemModel(
        title: 'Login From An Unknown Device',
        message:
            'Your account was logged into from a new IP address in Paris, France.',
        type: NotificationType.error,
      ),
      NotificationItemModel(
        title: 'Deposit Successful',
        message:
            'Your deposit of \$5,000 USD has been confirmed and added to your balance.',
        type: NotificationType.success,
      ),
      NotificationItemModel(
        title: 'Price Alert',
        message: 'Ethereum (ETH) has dropped below \$3,000.',
        type: NotificationType.warning,
      ),
    ];

    emit(state.copyWith(
        status: NotificationsStatus.success, notifications: mockNotifications));
  }

  void markAllAsRead() {
    emit(state.copyWith(notifications: []));
  }
}

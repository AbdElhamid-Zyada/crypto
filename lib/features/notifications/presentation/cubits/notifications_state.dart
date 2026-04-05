import 'package:crypto_tarde/features/notifications/domain/models/notification_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'notifications_state.freezed.dart';

enum NotificationsStatus { initial, loading, success, failure }

@freezed
class NotificationsState with _$NotificationsState {
  const factory NotificationsState({
    @Default(NotificationsStatus.initial) NotificationsStatus status,
    @Default([]) List<NotificationItemModel> notifications,
    String? errorMessage,
  }) = _NotificationsState;
}

import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_state.freezed.dart';

enum ProfileStatus { initial, loading, success, failure, loggedOut }

@freezed
class ProfileState with _$ProfileState {
  const factory ProfileState({
    @Default(ProfileStatus.initial) ProfileStatus status,
    @Default('Unknown') String identifier,
    @Default('********') String password,
    @Default('email') String method,
    String? errorMessage,
  }) = _ProfileState;
}

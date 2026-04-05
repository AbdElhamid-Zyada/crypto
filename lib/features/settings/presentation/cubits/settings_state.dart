import 'package:freezed_annotation/freezed_annotation.dart';

part 'settings_state.freezed.dart';

@freezed
class SettingsState with _$SettingsState {
  const factory SettingsState({
    @Default('English') String language,
    @Default('USD') String currency,
    @Default('Use Device Settings') String appearance,
    @Default('Customize') String preference,
    @Default('v1.2.3') String appVersion,
  }) = _SettingsState;
}

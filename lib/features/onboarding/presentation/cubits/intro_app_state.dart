import 'package:freezed_annotation/freezed_annotation.dart';

part 'intro_app_state.freezed.dart';

@freezed
class IntroAppState with _$IntroAppState {
  const factory IntroAppState({
    @Default(0) int currentIndex,
    @Default(false) bool isCompleted,
  }) = _IntroAppState;
}

import 'package:crypto_tarde/core/storage/preferences_helper.dart';
import 'package:crypto_tarde/features/onboarding/presentation/cubits/intro_app_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class IntroAppCubit extends Cubit<IntroAppState> {
  IntroAppCubit() : super(const IntroAppState());

  void updateIndex(int index) {
    emit(state.copyWith(currentIndex: index));
  }

  Future<void> completeOnboarding() async {
    await PreferencesHelper().setHasSeenOnboarding(true);
    emit(state.copyWith(isCompleted: true));
  }
}

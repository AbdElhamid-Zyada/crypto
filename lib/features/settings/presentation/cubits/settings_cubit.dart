import 'package:crypto_tarde/features/settings/presentation/cubits/settings_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SettingsCubit extends Cubit<SettingsState> {
  SettingsCubit() : super(const SettingsState());

  void changeLanguage(String newLanguage) {
    emit(state.copyWith(language: newLanguage));
  }

  void changeCurrency(String newCurrency) {
    emit(state.copyWith(currency: newCurrency));
  }

  void changeAppearance(String newAppearance) {
    emit(state.copyWith(appearance: newAppearance));
  }
}

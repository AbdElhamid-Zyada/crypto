import 'package:crypto_tarde/core/database/database_helper.dart';
import 'package:crypto_tarde/core/storage/preferences_helper.dart';
import 'package:crypto_tarde/features/profile/presentation/cubits/profile_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit() : super(const ProfileState());

  void loadUserProfile() async {
    emit(state.copyWith(status: ProfileStatus.loading));

    final identifier = PreferencesHelper().getUserIdentifier();
    if (identifier != null) {
      final user = await DatabaseHelper().getUser(identifier);
      if (user != null) {
        emit(
          state.copyWith(
            status: ProfileStatus.success,
            identifier: user['identifier'] ?? 'Unknown',
            password: user['password'] ?? '********',
            method: user['method'] ?? 'email',
          ),
        );
      } else {
        emit(state.copyWith(
            status: ProfileStatus.failure,
            errorMessage: 'User not found in database.'));
      }
    } else {
      emit(state.copyWith(
          status: ProfileStatus.failure,
          errorMessage: 'No active session found.'));
    }
  }

  void logout() async {
    await PreferencesHelper().setLoggedIn(false);
    emit(state.copyWith(status: ProfileStatus.loggedOut));
  }
}

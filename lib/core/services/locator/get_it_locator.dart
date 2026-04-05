import 'package:crypto_tarde/core/networking/api_service.dart';
import 'package:crypto_tarde/core/networking/dio_factory.dart';
import 'package:crypto_tarde/features/coin_details/data/repos/coin_details_repo.dart';
import 'package:crypto_tarde/features/coin_details/data/repos/coin_details_repo_impl.dart';
import 'package:crypto_tarde/features/coin_details/presentation/cubits/coin_details_cubit/coin_details_cubit.dart';
import 'package:crypto_tarde/features/home/data/repos/home_repo.dart';
import 'package:crypto_tarde/features/home/data/repos/home_repo_impl.dart';
import 'package:crypto_tarde/features/home/presentation/cubits/home_cubit/home_cubit.dart';
import 'package:crypto_tarde/features/market/data/repos/markets_repo.dart';
import 'package:crypto_tarde/features/market/data/repos/markets_repo_impl.dart';
import 'package:crypto_tarde/features/market/presentation/cubits/markets_cubit/markets_cubit.dart';
import 'package:crypto_tarde/features/wallet/presentation/cubits/wallet_cubit.dart';
import 'package:crypto_tarde/features/notifications/presentation/cubits/notifications_cubit.dart';
import 'package:crypto_tarde/features/auth/presentation/cubits/auth_cubit.dart';
import 'package:crypto_tarde/features/profile/presentation/cubits/profile_cubit.dart';
import 'package:crypto_tarde/features/settings/presentation/cubits/settings_cubit.dart';
import 'package:crypto_tarde/features/onboarding/presentation/cubits/intro_app_cubit.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

Future<void> setupLocator() async {
  final Dio dio = DioFactory.getDio();
  getIt.registerLazySingleton<ApiService>(() => ApiService(dio));

  getIt.registerLazySingleton<HomeRepo>(
    () => HomeRepoImpl(getIt<ApiService>()),
  );

  getIt.registerLazySingleton<MarketsRepo>(
    () => MarketsRepoImpl(getIt<ApiService>()),
  );

  getIt.registerLazySingleton<CoinDetailsRepo>(
    () => CoinDetailsRepoImpl(getIt<ApiService>()),
  );

  getIt.registerFactory<HomeCubit>(() => HomeCubit(getIt<HomeRepo>()));
  getIt.registerFactory<MarketsCubit>(() => MarketsCubit(getIt<MarketsRepo>()));
  getIt.registerFactory<CoinDetailsCubit>(
    () => CoinDetailsCubit(getIt<CoinDetailsRepo>()),
  );

  getIt.registerFactory<WalletCubit>(() => WalletCubit());
  getIt.registerFactory<NotificationsCubit>(() => NotificationsCubit());
  getIt.registerFactory<AuthCubit>(() => AuthCubit());
  getIt.registerFactory<ProfileCubit>(() => ProfileCubit());
  getIt.registerFactory<SettingsCubit>(() => SettingsCubit());
  getIt.registerFactory<IntroAppCubit>(() => IntroAppCubit());
}

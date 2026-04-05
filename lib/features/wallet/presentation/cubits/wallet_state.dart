import 'package:crypto_tarde/features/wallet/domain/models/wallet_asset_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'wallet_state.freezed.dart';

enum WalletStatus { initial, loading, success, failure }

@freezed
class WalletState with _$WalletState {
  const factory WalletState({
    @Default(WalletStatus.initial) WalletStatus status,
    @Default([]) List<WalletAssetModel> assets,
    @Default(true) bool isBalanceVisible,
    @Default(0) int selectedActionIndex,
    String? errorMessage,
  }) = _WalletState;
}

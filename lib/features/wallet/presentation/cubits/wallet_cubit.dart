import 'package:crypto_tarde/features/wallet/domain/models/wallet_asset_model.dart';
import 'package:crypto_tarde/features/wallet/presentation/cubits/wallet_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class WalletCubit extends Cubit<WalletState> {
  WalletCubit() : super(const WalletState());

  void fetchWalletData() async {
    emit(state.copyWith(status: WalletStatus.loading));

    await Future.delayed(const Duration(seconds: 1));

    final mockAssets = [
      WalletAssetModel(
        name: 'Bitcoin',
        symbol: 'BTC',
        iconAsset: 'assets/images/svg/bitcoin.svg',
        cryptoBalance: '1.2045',
        fiatBalance: '\$48,554.23',
      ),
      WalletAssetModel(
        name: 'Ethereum',
        symbol: 'ETH',
        iconAsset: 'assets/images/svg/ethernum.svg',
        cryptoBalance: '14.5',
        fiatBalance: '\$31,900.00',
      ),
      WalletAssetModel(
        name: 'Cardano',
        symbol: 'ADA',
        iconAsset: 'assets/images/svg/cardano.svg',
        cryptoBalance: '1450.0',
        fiatBalance: '\$725.00',
      ),
      WalletAssetModel(
        name: 'SHIBA INU',
        symbol: 'SHIB',
        iconAsset: 'assets/images/svg/ahiba_inu.svg',
        cryptoBalance: '1000000.0',
        fiatBalance: '\$10.00',
      ),
      WalletAssetModel(
        name: 'HIFI',
        symbol: 'MFT',
        iconAsset: 'assets/images/svg/hifi_finance.svg',
        cryptoBalance: '500.0',
        fiatBalance: '\$25.00',
      ),
      WalletAssetModel(
        name: 'REN',
        symbol: 'REN',
        iconAsset: 'assets/images/svg/ren.svg',
        cryptoBalance: '100.0',
        fiatBalance: '\$5.00',
      ),
    ];

    emit(state.copyWith(status: WalletStatus.success, assets: mockAssets));
  }

  void toggleBalanceVisibility() {
    emit(state.copyWith(isBalanceVisible: !state.isBalanceVisible));
  }

  void changeActionIndex(int index) {
    emit(state.copyWith(selectedActionIndex: index));
  }
}

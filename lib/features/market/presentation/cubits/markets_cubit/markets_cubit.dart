import 'package:crypto_tarde/core/utils/enums/margin_mode.dart';
import 'package:crypto_tarde/core/utils/enums/risk_level.dart';
import 'package:crypto_tarde/core/utils/enums/trade_side.dart';
import 'package:crypto_tarde/features/home/data/models/coin_markets_request_model.dart';
import 'package:crypto_tarde/features/home/data/models/coin_response_model.dart';
import 'package:crypto_tarde/features/market/data/repos/markets_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'markets_cubit.freezed.dart';
part 'markets_state.dart';

class MarketsCubit extends Cubit<MarketsState> {
  final MarketsRepo _marketsRepo;

  MarketsCubit(this._marketsRepo) : super(const MarketsState());

  Future<void> getMarketsCoins({int page = 1}) async {
    if (page == 1) {
      emit(
        state.copyWith(
          status: MarketsStatus.loading,
          currentPage: 1,
          coins: [],
        ),
      );
    } else {
      emit(state.copyWith(isLoadingMore: true));
    }

    final result = await _marketsRepo.getMarketsCoins(
      CoinMarketsRequestModel(perPage: 15, page: page),
    );

    result.when(
      success: (newCoins) {
        final List<CoinResponseModel> updatedCoins =
            page == 1 ? newCoins : [...state.coins, ...newCoins];

        emit(
          state.copyWith(
            status: MarketsStatus.success,
            coins: updatedCoins,
            currentPage: page,
            isLoadingMore: false,
          ),
        );
      },
      failure: (error) {
        emit(
          state.copyWith(
            status: MarketsStatus.failure,
            errorMessage: error.errMessages,
            isLoadingMore: false,
          ),
        );
      },
    );
  }

  void loadMore() {
    if (state.isLoadingMore || state.status == MarketsStatus.loading) return;
    getMarketsCoins(page: state.currentPage + 1);
  }

  void selectConvertCoin({
    required bool isFrom,
    required CoinResponseModel coin,
  }) {
    if (isFrom) {
      emit(state.copyWith(fromCoin: coin));
    } else {
      emit(state.copyWith(toCoin: coin));
    }
    _calculateRate();
    updateConvertAmounts(isFromUpdate: true, amount: state.fromAmount);
  }

  void _calculateRate() {
    if (state.fromCoin != null && state.toCoin != null) {
      final double newRate =
          state.fromCoin!.currentPrice / state.toCoin!.currentPrice;
      emit(state.copyWith(rate: newRate));
    }
  }

  void updateConvertAmounts({
    required bool isFromUpdate,
    required double amount,
  }) {
    if (state.rate == 0) return;

    if (isFromUpdate) {
      emit(state.copyWith(fromAmount: amount, toAmount: amount * state.rate));
    } else {
      emit(state.copyWith(toAmount: amount, fromAmount: amount / state.rate));
    }
  }

  void swapConvertCurrencies() {
    if (state.fromCoin == null || state.toCoin == null) return;
    final tempCoin = state.fromCoin;
    final tempAmount = state.fromAmount;

    emit(
      state.copyWith(
        fromCoin: state.toCoin,
        toCoin: tempCoin,
        fromAmount: state.toAmount,
        toAmount: tempAmount,
      ),
    );
    _calculateRate();
  }

  void changeLeverage(double value) {
    emit(state.copyWith(leverage: value));
    _updateMarginCalculations();
  }

  void changeMarginMode(MarginMode mode) {
    emit(state.copyWith(marginMode: mode));
  }

  void selectMarginCoin(CoinResponseModel coin) {
    emit(state.copyWith(selectedMarginCoin: coin));
    _updateMarginCalculations();
  }

  void updateMarginAmount(double amount) {
    emit(state.copyWith(amountToTrade: amount));
    _updateMarginCalculations();
  }

  void _updateMarginCalculations() {
    if (state.selectedMarginCoin == null) return;

    final currentPrice = state.selectedMarginCoin!.currentPrice;
    final leverage = state.leverage;
    final balance = state.availableBalance;
    final amountInput = state.amountToTrade;

    final maxBuy = (balance * leverage) / currentPrice;
    final totalOrderValueUSD = amountInput * leverage;
    final actualOrderAmount = totalOrderValueUSD / currentPrice;
    final liquidationPrice = currentPrice * (1 - (1 / leverage) + 0.01);
    final riskPercentage = leverage / 20.0;

    RiskLevel riskLevel;
    if (leverage <= 5) {
      riskLevel = RiskLevel.low;
    } else if (leverage <= 12) {
      riskLevel = RiskLevel.moderate;
    } else {
      riskLevel = RiskLevel.high;
    }

    emit(
      state.copyWith(
        maxBuy: maxBuy,
        liquidationPrice: liquidationPrice,
        riskPercentage: riskPercentage,
        riskLevel: riskLevel,
        totalOrderValueUSD: totalOrderValueUSD,
        actualOrderAmount: actualOrderAmount,
      ),
    );
  }

  void openMarginPosition(TradeSide side) async {
    emit(state.copyWith(tradeStatus: TradeStatus.loading));
    await Future.delayed(const Duration(seconds: 2));
    emit(state.copyWith(tradeStatus: TradeStatus.success));
  }

  void resetForm() {
    emit(
      state.copyWith(
        amountToTrade: 0.0,
        tradeStatus: TradeStatus.initial,
        actualOrderAmount: 0.0,
        totalOrderValueUSD: 0.0,
      ),
    );
  }

  void updateFiatAmount(double amount) {
    emit(state.copyWith(fiatDepositAmount: amount));
  }

  void selectPaymentMethod(int index) {
    emit(state.copyWith(selectedPaymentMethodIndex: index));
  }

  Future<void> depositFiat(double amount) async {
    if (amount <= 0) return;
    emit(state.copyWith(tradeStatus: TradeStatus.loading));
    await Future.delayed(const Duration(seconds: 2));
    final newBalance = state.availableBalance + amount;
    emit(
      state.copyWith(
        tradeStatus: TradeStatus.success,
        availableBalance: newBalance,
        fiatDepositAmount: 0.0,
      ),
    );
  }
}

import 'package:crypto_tarde/core/services/locator/get_it_locator.dart';
import 'package:crypto_tarde/features/home/presentation/cubits/home_cubit/home_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_colors.dart';
import '../widgets/home_header.dart';
import '../widgets/trading_option_card.dart';
import '../widgets/coin_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<HomeCubit>()..getHomeData(),
      child: const HomeView(),
    );
  }
}

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightBackground,
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 120.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const HomeHeader(),
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TradingOptionCard(
                    title: 'P2P Trading',
                    subtitle: 'Bank Transfer, Paypal Revolut...',
                    imageAsset: 'assets/images/png/rocket.png',
                    onTap: () {},
                  ),
                  TradingOptionCard(
                    title: 'Credit/Debit Card',
                    subtitle: 'Visa, Mastercard',
                    imageAsset: 'assets/images/png/credit.png',
                    onTap: () {},
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Recent Coin',
                    style: TextStyle(
                      color: AppColors.textDark,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  BlocBuilder<HomeCubit, HomeState>(
                    buildWhen: (previous, current) =>
                        previous.recentCoinsStatus !=
                            current.recentCoinsStatus ||
                        previous.recentCoins != current.recentCoins,
                    builder: (context, state) {
                      if (state.recentCoinsStatus == HomeStatus.loading) {
                        return const Center(child: CircularProgressIndicator());
                      } else if (state.recentCoinsStatus ==
                          HomeStatus.failure) {
                        return Center(
                            child: Text(state.errorMessage ?? 'Error'));
                      }
                      return _buildCoinsList(state.recentCoins);
                    },
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Top Coins',
                    style: TextStyle(
                      color: AppColors.textDark,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  BlocBuilder<HomeCubit, HomeState>(
                    buildWhen: (previous, current) =>
                        previous.topCoinsStatus != current.topCoinsStatus ||
                        previous.topCoins != current.topCoins,
                    builder: (context, state) {
                      if (state.topCoinsStatus == HomeStatus.loading) {
                        return const Center(child: CircularProgressIndicator());
                      } else if (state.topCoinsStatus == HomeStatus.failure) {
                        return Center(
                            child: Text(state.errorMessage ?? 'Error'));
                      }
                      return _buildCoinsList(state.topCoins);
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCoinsList(List coins) {
    if (coins.isEmpty) {
      return const SizedBox(
        height: 140,
        child: Center(child: Text('No coins found')),
      );
    }
    return SizedBox(
      height: 140,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        itemCount: coins.length,
        itemBuilder: (context, index) {
          final coin = coins[index];
          return CoinCard(
            price: coin.currentPrice.toStringAsFixed(2),
            pair: '${coin.symbol.toUpperCase()}/USD',
            change: '${coin.priceChangePercentage24h.toStringAsFixed(2)}%',
            isPositive: coin.priceChangePercentage24h > 0,
            coinImageUrl: coin.image,
          );
        },
      ),
    );
  }
}

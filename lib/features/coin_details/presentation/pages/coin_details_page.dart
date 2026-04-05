import 'package:crypto_tarde/core/services/locator/get_it_locator.dart';
import 'package:crypto_tarde/features/coin_details/presentation/cubits/coin_details_cubit/coin_details_cubit.dart';
import 'package:crypto_tarde/features/coin_details/presentation/cubits/coin_details_cubit/coin_details_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_colors.dart';

class CoinDetailsPage extends StatelessWidget {
  final String coinId;

  const CoinDetailsPage({super.key, required this.coinId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<CoinDetailsCubit>()..fetchCoinDetails(coinId),
      child: const CoinDetailsView(),
    );
  }
}

class CoinDetailsView extends StatelessWidget {
  const CoinDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      appBar: AppBar(
        backgroundColor: AppColors.darkSurface,
        title: BlocBuilder<CoinDetailsCubit, CoinDetailsState>(
          builder: (context, state) {
            return Text(state.coinDetails?.name ?? 'Details');
          },
        ),
      ),
      body: BlocBuilder<CoinDetailsCubit, CoinDetailsState>(
        builder: (context, state) {
          if (state.status == CoinDetailsStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state.status == CoinDetailsStatus.failure) {
            return Center(
                child: Text(state.errorMessage ?? 'Error',
                    style: const TextStyle(color: Colors.white)));
          }

          final details = state.coinDetails;
          if (details == null) return const SizedBox();

          return SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Image.network(details.image.large,
                      width: 100, height: 100),
                ),
                const SizedBox(height: 24),
                Text(
                  details.name,
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold),
                ),
                Text(
                  details.symbol.toUpperCase(),
                  style: const TextStyle(color: AppColors.grey, fontSize: 16),
                ),
                const SizedBox(height: 16),
                Text(
                  '\$${details.marketData.currentPrice['usd']?.toStringAsFixed(2)}',
                  style: const TextStyle(
                      color: AppColors.primary,
                      fontSize: 32,
                      fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 24),
                const Text(
                  'About',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text(
                  details.description.en.isNotEmpty
                      ? details.description.en
                      : 'No description available.',
                  maxLines: 10,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Colors.white70, fontSize: 14),
                ),
                const SizedBox(height: 32),
                const Text(
                  'Market Statistics',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                _buildStatRow(
                    'Market Cap', '\$${details.marketData.marketCap['usd']}'),
                _buildStatRow(
                    '24h High', '\$${details.marketData.high24h['usd']}'),
                _buildStatRow(
                    '24h Low', '\$${details.marketData.low24h['usd']}'),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildStatRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: const TextStyle(color: AppColors.grey, fontSize: 14)),
          Text(value,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}

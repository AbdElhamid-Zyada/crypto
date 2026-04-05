import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class CoinCard extends StatelessWidget {
  final String price;
  final String pair;
  final String change;
  final bool isPositive;
  final String? coinIconAsset;
  final String? coinImageUrl;
  final String? chartImageAsset;

  const CoinCard({
    super.key,
    required this.price,
    required this.pair,
    required this.change,
    required this.isPositive,
    this.coinIconAsset,
    this.coinImageUrl,
    this.chartImageAsset,
  });

  @override
  Widget build(BuildContext context) {
    final changeColor = isPositive ? AppColors.priceGreen : AppColors.priceRed;

    return Container(
      width: 150,
      margin: const EdgeInsets.only(right: 16.0),
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: AppColors.cardWhite,
        borderRadius: BorderRadius.circular(16.0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  price,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: changeColor,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              _buildIcon(),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Flexible(
                child: Text(
                  pair,
                  style: const TextStyle(color: AppColors.textDark, fontSize: 11),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 4),
              Flexible(
                child: Text(
                  change,
                  style: TextStyle(color: changeColor, fontSize: 11),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const Spacer(),
          if (chartImageAsset != null)
            Image.asset(
              chartImageAsset!,
              width: double.infinity,
              height: 40,
              fit: BoxFit.contain,
            )
          else
            const SizedBox(
                height: 40,
                child: Center(
                    child: Icon(Icons.show_chart, color: AppColors.grey))),
        ],
      ),
    );
  }

  Widget _buildIcon() {
    if (coinImageUrl != null) {
      return Image.network(
        coinImageUrl!,
        width: 24,
        height: 24,
        errorBuilder: (context, error, stackTrace) =>
            const Icon(Icons.monetization_on, size: 24, color: AppColors.grey),
      );
    }

    if (coinIconAsset != null) {
      return const Icon(Icons.monetization_on, size: 24, color: AppColors.grey);
    }
    return const Icon(Icons.monetization_on, size: 24, color: AppColors.grey);
  }
}

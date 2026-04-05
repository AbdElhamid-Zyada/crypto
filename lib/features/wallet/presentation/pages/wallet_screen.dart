import 'package:crypto_tarde/core/services/locator/get_it_locator.dart';
import 'package:crypto_tarde/features/wallet/presentation/cubits/wallet_cubit.dart';
import 'package:crypto_tarde/features/wallet/presentation/cubits/wallet_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_colors.dart';
import '../widgets/wallet_asset_tile.dart';

class WalletScreen extends StatelessWidget {
  const WalletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<WalletCubit>()..fetchWalletData(),
      child: const WalletView(),
    );
  }
}

class WalletView extends StatelessWidget {
  const WalletView({super.key});

  final List<String> _actions = const ['Deposit', 'Withdraw', 'Transfer'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeaderSection(),
            _buildActionButtons(),
            const SizedBox(height: 8),
            Expanded(
              child: BlocBuilder<WalletCubit, WalletState>(
                builder: (context, state) {
                  if (state.status == WalletStatus.loading) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (state.status == WalletStatus.failure) {
                    return Center(
                        child: Text(state.errorMessage ?? 'Error',
                            style: const TextStyle(color: Colors.white)));
                  }
                  return ListView.builder(
                    padding: const EdgeInsets.only(bottom: 120),
                    itemCount: state.assets.length,
                    itemBuilder: (context, index) {
                      return WalletAssetTile(
                        asset: state.assets[index],
                        isBalanceVisible: state.isBalanceVisible,
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderSection() {
    return BlocBuilder<WalletCubit, WalletState>(
      buildWhen: (previous, current) =>
          previous.isBalanceVisible != current.isBalanceVisible,
      builder: (context, state) {
        return Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Current Balance',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 14,
                    ),
                  ),
                  IconButton(
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                    icon: Icon(
                      state.isBalanceVisible
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                      color: AppColors.textSecondary,
                      size: 20,
                    ),
                    onPressed: () {
                      context.read<WalletCubit>().toggleBalanceVisibility();
                    },
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                state.isBalanceVisible ? '40,059.83' : '********',
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                state.isBalanceVisible ? '\$468,554.23' : '********',
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildActionButtons() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
      decoration: BoxDecoration(
        color: const Color(0xFF1E2329),
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: BlocBuilder<WalletCubit, WalletState>(
        buildWhen: (previous, current) =>
            previous.selectedActionIndex != current.selectedActionIndex,
        builder: (context, state) {
          return Row(
            children: List.generate(_actions.length, (index) {
              final isActive = state.selectedActionIndex == index;
              return Expanded(
                child: GestureDetector(
                  onTap: () {
                    context.read<WalletCubit>().changeActionIndex(index);
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 14.0),
                    decoration: BoxDecoration(
                      color: isActive ? AppColors.primary : Colors.transparent,
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      _actions[index],
                      style: TextStyle(
                        color: isActive
                            ? AppColors.darkBackground
                            : AppColors.textSecondary,
                        fontSize: 14,
                        fontWeight:
                            isActive ? FontWeight.bold : FontWeight.normal,
                      ),
                    ),
                  ),
                ),
              );
            }),
          );
        },
      ),
    );
  }
}

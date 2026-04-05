import 'package:crypto_tarde/core/services/locator/get_it_locator.dart';
import 'package:crypto_tarde/features/auth/presentation/cubits/auth_cubit.dart';
import 'package:crypto_tarde/features/auth/presentation/cubits/auth_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../../../../core/widgets/social_login_button.dart';
import '../../../../core/routes/app_router.dart';

class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<AuthCubit>(),
      child: const AuthView(),
    );
  }
}

class AuthView extends StatefulWidget {
  const AuthView({super.key});

  @override
  State<AuthView> createState() => _AuthViewState();
}

class _AuthViewState extends State<AuthView> {
  final TextEditingController _identifierController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _identifierController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state.status == AuthStatus.success) {
          context.go(AppRouter.home);
        } else if (state.status == AuthStatus.failure &&
            state.errorMessage != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.errorMessage!)),
          );
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.darkBackground,
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: BlocBuilder<AuthCubit, AuthState>(
              builder: (context, state) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    IconButton(
                      padding: EdgeInsets.zero,
                      alignment: Alignment.centerLeft,
                      icon: const Icon(Icons.close,
                          color: AppColors.grey, size: 28),
                      onPressed: () => context.pop(),
                    ),
                    const SizedBox(height: 24),
                    _buildAuthToggle(context, state),
                    const SizedBox(height: 32),
                    Text(
                      state.isLogin ? 'Sign in' : 'Sign up',
                      style: const TextStyle(
                        color: AppColors.white,
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 32),
                    if (state.isEmailMethod)
                      CustomTextField(
                        controller: _identifierController,
                        label: 'Email',
                        hintText: 'Enter your email',
                        keyboardType: TextInputType.emailAddress,
                        trailingActionText: state.isLogin
                            ? 'Sign in with mobile'
                            : 'Register with mobile',
                        onTrailingActionTap: () =>
                            context.read<AuthCubit>().toggleMethod(false),
                      )
                    else
                      CustomTextField(
                        controller: _identifierController,
                        label: 'Mobile Number',
                        hintText: 'Enter your mobile',
                        keyboardType: TextInputType.phone,
                        trailingActionText: state.isLogin
                            ? 'Sign in with email'
                            : 'Register with email',
                        onTrailingActionTap: () =>
                            context.read<AuthCubit>().toggleMethod(true),
                      ),
                    const SizedBox(height: 24),
                    CustomTextField(
                      controller: _passwordController,
                      label: 'Password',
                      hintText: 'Enter your password',
                      isPassword: true,
                    ),
                    const SizedBox(height: 16),
                    if (state.isLogin)
                      Align(
                        alignment: Alignment.centerLeft,
                        child: TextButton(
                          onPressed: () {},
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.zero,
                            minimumSize: Size.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          child: const Text(
                            'Forgot password?',
                            style: TextStyle(
                                color: AppColors.primary, fontSize: 14),
                          ),
                        ),
                      ),
                    const SizedBox(height: 32),
                    SizedBox(
                      width: double.infinity,
                      child: CustomButton(
                        text: state.isLogin ? 'Sign in' : 'Sign up',
                        isLoading: state.status == AuthStatus.loading,
                        onPressed: () {
                          context.read<AuthCubit>().authenticate(
                                _identifierController.text.trim(),
                                _passwordController.text,
                              );
                        },
                      ),
                    ),
                    const SizedBox(height: 32),
                    const Center(
                      child: Text(
                        'Or login with',
                        style: TextStyle(color: AppColors.grey, fontSize: 14),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Row(
                      children: [
                        SocialLoginButton(
                          text: 'Facebook',
                          icon: Icons.facebook,
                          iconColor: Colors.blue,
                          onPressed: () {},
                        ),
                        const SizedBox(width: 16),
                        SocialLoginButton(
                          text: 'Google',
                          icon: Icons.g_mobiledata,
                          iconColor: Colors.red,
                          onPressed: () {},
                        ),
                      ],
                    ),
                    const SizedBox(height: 48),
                    if (state.isLogin)
                      Center(
                        child: Column(
                          children: [
                            IconButton(
                              iconSize: 48,
                              icon: const Icon(Icons.fingerprint,
                                  color: AppColors.primary),
                              onPressed: () {},
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              'Use fingerprint instead?',
                              style: TextStyle(
                                  color: AppColors.grey, fontSize: 14),
                            ),
                          ],
                        ),
                      ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAuthToggle(BuildContext context, AuthState state) {
    return Container(
      height: 50,
      decoration: BoxDecoration(
        color: AppColors.toggleBackground,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () => context.read<AuthCubit>().toggleAuthMode(true),
              child: Container(
                decoration: BoxDecoration(
                  color: state.isLogin
                      ? AppColors.toggleActive
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                ),
                alignment: Alignment.center,
                child: Text(
                  'Sign in',
                  style: TextStyle(
                    color: state.isLogin ? AppColors.white : AppColors.grey,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: GestureDetector(
              onTap: () => context.read<AuthCubit>().toggleAuthMode(false),
              child: Container(
                decoration: BoxDecoration(
                  color: !state.isLogin
                      ? AppColors.toggleActive
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                ),
                alignment: Alignment.center,
                child: Text(
                  'Sign up',
                  style: TextStyle(
                    color: !state.isLogin ? AppColors.white : AppColors.grey,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

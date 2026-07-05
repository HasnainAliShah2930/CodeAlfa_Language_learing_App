import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/constants/app_colors.dart';
import '../../core/di/injection_container.dart';
import '../bloc/splash/splash_bloc.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<SplashBloc>()..add(InitializeApp()),
      child: BlocListener<SplashBloc, SplashState>(
        listener: (context, state) {
          if (state is NavigateToHome) {
            context.go('/');
          } else if (state is NavigateToOnboarding) {
            context.go('/onboarding');
          } else if (state is NavigateToLogin) {
            context.go('/login');
          }
        },
        child: Scaffold(
          backgroundColor: AppColors.primary,
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: const Icon(Icons.translate_rounded, size: 80, color: AppColors.primary),
                ).animate().scale(duration: 800.ms, curve: Curves.easeOutBack).fadeIn(duration: 800.ms),
                const SizedBox(height: 24),
                const Text(
                  'Learn Languages',
                  style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white),
                ).animate().slideY(begin: 0.3, end: 0, duration: 800.ms, curve: Curves.easeOut).fadeIn(duration: 800.ms),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

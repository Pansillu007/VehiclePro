import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:vehicle_service_app/core/theme/app_theme.dart';
import 'package:vehicle_service_app/core/widgets/app_logo.dart';
import 'package:vehicle_service_app/features/auth/providers/auth_provider.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _handleStartup();
  }

  Future<void> _handleStartup() async {
    // Initial delay for logo animation
    await Future.delayed(const Duration(seconds: 2));
    
    if (!mounted) return;

    // Normal session check
    final user = await ref.read(authProvider.future);
    if (mounted) {
      if (user != null) {
        context.go('/dashboard');
      } else {
        context.go('/login');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const AppLogo(size: 80)
                  .animate()
                  .scale(duration: 800.ms, curve: Curves.easeOutBack)
                  .shimmer(delay: 1.seconds, duration: 1.5.seconds),
              const SizedBox(height: 32),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  'VehiclePro',
                  style: Theme.of(context).textTheme.displayLarge?.copyWith(
                        fontSize: 40,
                        letterSpacing: 4,
                      ),
                ),
              ).animate().fadeIn(delay: 500.ms).slideY(begin: 0.5),
              const SizedBox(height: 64),
              const CircularProgressIndicator(
                color: AppColors.primaryBlue,
                strokeWidth: 2,
              ).animate().fadeIn(delay: 1.seconds),
            ],
          ),
        ),
      ),
    );
  }
}

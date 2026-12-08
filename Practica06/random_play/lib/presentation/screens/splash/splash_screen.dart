import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:random_play/presentation/providers/providers.dart';
import 'package:random_play/presentation/providers/settings/settings_provider.dart';

class SplashScreen extends ConsumerStatefulWidget {
  static const name = 'splash-screen';

  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Precarga inicial de listas mientras corre la animación
    Future.microtask(() {
      ref.read(nowPlayingMoviesProvider);
      ref.read(popularMoviesProvider);
      ref.read(topRatedMoviesProvider);
      ref.read(upcomingMoviesProvider);
    });

    Future.delayed(const Duration(milliseconds: 2300), () {
      if (mounted) {
        context.go('/home/0');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final strings = ref.watch(settingsProvider).strings;

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ZoomIn(
              duration: const Duration(milliseconds: 900),
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: colors.primary.withValues(alpha: 0.15),
                  border: Border.all(color: colors.primary, width: 2.5),
                ),
                child: Icon(
                  Icons.play_arrow_rounded,
                  size: 72,
                  color: colors.primary,
                ),
              ),
            ),
            const SizedBox(height: 24),
            FadeInUp(
              delay: const Duration(milliseconds: 350),
              duration: const Duration(milliseconds: 700),
              child: Text(
                strings.appName,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                    ),
              ),
            ),
            const SizedBox(height: 20),
            FadeIn(
              delay: const Duration(milliseconds: 700),
              child: SizedBox(
                width: 28,
                height: 28,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  color: colors.primary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:random_play/presentation/providers/settings/settings_provider.dart';

class CustomBottomNavigation extends ConsumerWidget {
  final int currentIndex;

  const CustomBottomNavigation({
    super.key,
    required this.currentIndex,
  });

  void onItemTapped(BuildContext context, int index) {
    switch (index) {
      case 0:
        context.go('/home/0');
        break;
      case 1:
        context.go('/home/1');
        break;
      case 2:
        context.go('/home/2');
        break;
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = ref.watch(settingsProvider).strings;
    final colors = Theme.of(context).colorScheme;

    return BottomNavigationBar(
      elevation: 0,
      currentIndex: currentIndex,
      selectedItemColor: colors.primary,
      onTap: (value) => onItemTapped(context, value),
      items: [
        BottomNavigationBarItem(
          icon: const Icon(Icons.home_max),
          label: strings.home,
        ),
        BottomNavigationBarItem(
          icon: const Icon(Icons.label_outline),
          label: strings.popular,
        ),
        BottomNavigationBarItem(
          icon: const Icon(Icons.favorite_outline),
          label: strings.favorites,
        ),
      ],
    );
  }
}
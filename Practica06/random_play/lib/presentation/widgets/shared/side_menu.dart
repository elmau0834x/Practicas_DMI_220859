import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:random_play/config/i18n/app_language.dart';
import 'package:random_play/presentation/providers/settings/settings_provider.dart';

class SideMenu extends ConsumerWidget {
  const SideMenu({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);
    final strings = settings.strings;
    final colors = Theme.of(context).colorScheme;

    return Drawer(
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          children: [
            Row(
              children: [
                Icon(Icons.play_circle_fill_rounded, color: colors.primary, size: 34),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      strings.appName,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    Text(
                      settings.isTv ? strings.series : strings.movies,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: colors.primary,
                          ),
                    ),
                  ],
                ),
              ],
            ),
            const Divider(height: 28),
            Padding(
              padding: const EdgeInsets.only(left: 4, bottom: 12),
              child: Text(
                strings.settings.toUpperCase(),
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: colors.primary,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.1,
                    ),
              ),
            ),
            Text(
              strings.content,
              style: Theme.of(context).textTheme.titleSmall,
            ),
            const SizedBox(height: 8),
            SegmentedButton<ContentType>(
              segments: [
                ButtonSegment(
                  value: ContentType.movies,
                  icon: const Icon(Icons.movie_outlined),
                  label: Text(strings.movies),
                ),
                ButtonSegment(
                  value: ContentType.tv,
                  icon: const Icon(Icons.tv_outlined),
                  label: Text(strings.series),
                ),
              ],
              selected: {settings.contentType},
              onSelectionChanged: (selection) {
                ref
                    .read(settingsProvider.notifier)
                    .setContentType(selection.first);
              },
            ),
            const SizedBox(height: 24),
            Text(
              strings.language,
              style: Theme.of(context).textTheme.titleSmall,
            ),
            const SizedBox(height: 8),
            ...AppLanguages.all.map((lang) {
              final isSelected = lang.apiCode == settings.language.apiCode;
              return ListTile(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                selected: isSelected,
                selectedTileColor: colors.primary.withValues(alpha: 0.16),
                leading: Text(
                  lang.flag,
                  style: const TextStyle(fontSize: 22),
                ),
                title: Text(lang.name),
                trailing: isSelected
                    ? Icon(Icons.check_circle_rounded, color: colors.primary)
                    : null,
                onTap: () {
                  ref.read(settingsProvider.notifier).setLanguage(lang);
                },
              );
            }),
          ],
        ),
      ),
    );
  }
}
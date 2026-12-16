import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'auth_provider.dart';

final themeModeProvider = NotifierProvider<ThemeModeNotifier, ThemeMode>(
  ThemeModeNotifier.new,
);

class ThemeModeNotifier extends Notifier<ThemeMode> {
  @override
  ThemeMode build() =>
      ref.read(storageProvider).isDarkMode ? ThemeMode.dark : ThemeMode.light;

  Future<void> toggle() async {
    final goDark = state == ThemeMode.light;
    state = goDark ? ThemeMode.dark : ThemeMode.light;
    await ref.read(storageProvider).setDarkMode(goDark);
  }
}

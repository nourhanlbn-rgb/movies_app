import 'package:shared_preferences/shared_preferences.dart';

import 'dart:convert';

import '../models/movie.dart';

class StorageService {
  StorageService(this._prefs);
  final SharedPreferences _prefs;
  static const _loggedInKey = 'is_logged_in';
  bool get isLoggedIn => _prefs.getBool(_loggedInKey) ?? false;
  Future<void> setLoggedIn(bool value) => _prefs.setBool(_loggedInKey, value);
  static const _favoritesKey = 'favorites';

  List<Movie> getFavorites() {
    final saved = _prefs.getStringList(_favoritesKey) ?? [];
    return saved
        .map((s) => Movie.fromJson(jsonDecode(s) as Map<String, dynamic>))
        .toList();
  }

  Future<void> saveFavorites(List<Movie> movies) => _prefs.setStringList(
    _favoritesKey,
    movies.map((m) => jsonEncode(m.toJson())).toList(),
  );
  static const _darkModeKey = 'is_dark_mode';

  bool get isDarkMode => _prefs.getBool(_darkModeKey) ?? true;

  Future<void> setDarkMode(bool value) => _prefs.setBool(_darkModeKey, value);
}

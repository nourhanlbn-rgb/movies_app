import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../services/storage_service.dart';

final storageProvider = Provider<StorageService>(
  (ref) => throw UnimplementedError(),
);

final authProvider = NotifierProvider<AuthNotifier, bool>(AuthNotifier.new);

class AuthNotifier extends Notifier<bool> {
  @override
  bool build() => ref.read(storageProvider).isLoggedIn;
  Future<void> login() async {
    await ref.read(storageProvider).setLoggedIn(true);
    state = true;
  }

  Future<void> logout() async {
    await ref.read(storageProvider).setLoggedIn(false);
    state = false;
  }
}

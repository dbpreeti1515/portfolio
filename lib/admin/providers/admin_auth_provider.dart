import 'package:flutter_riverpod/flutter_riverpod.dart';

class AdminAuthNotifier extends Notifier<bool> {
  @override
  bool build() => false;

  void authenticate() => state = true;
}

final isAdminAuthenticatedProvider = NotifierProvider<AdminAuthNotifier, bool>(AdminAuthNotifier.new);

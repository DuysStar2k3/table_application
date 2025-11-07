import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../providers/auth_provider.dart';
import 'login_screen.dart';

class SettingScreen extends ConsumerWidget {
  const SettingScreen({super.key});
  static const routerName = '/settings';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Setting Screen')),
      body: Center(
        child: ElevatedButton(
          onPressed: () async {
            await ref.read(authProvider.notifier).logout();

            /// Điều hướng về login và xoá stack
            context.go(LoginScreen.routerName);
          },
          child: const Text("Đăng xuất"),
        ),
      ),
    );
  }
}

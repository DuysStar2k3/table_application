import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:test_application/presentation/providers/auth_provider.dart';
import 'package:test_application/presentation/screens/bag_screen.dart';
import 'package:test_application/presentation/screens/notes_screen.dart';
import 'package:test_application/presentation/screens/orders_screen.dart';
import 'package:test_application/presentation/screens/setting_screen.dart';
import '../../presentation/screens/login_screen.dart';
import '../../presentation/screens/home_screen.dart';
import '../../presentation/widgets/main_scaffold.dart';

final goRouterProvider = Provider<GoRouter>((ref) {
  final auth = ref.watch(authProvider);

  return GoRouter(
    initialLocation: LoginScreen.routerName,
    redirect: (context, state) {
      final loggedIn = auth.user != null;
      final path = state.uri.path;

      if (!loggedIn && path != LoginScreen.routerName) {
        return LoginScreen.routerName;
      }

      if (loggedIn && path == LoginScreen.routerName) {
        return HomeScreen.routerName;
      }
      return null;
    },
    routes: [
      GoRoute(path: LoginScreen.routerName, builder: (_, __) => LoginScreen()),
      ShellRoute(
        builder: (_, __, child) => MainScaffold(child: child),
        routes: [
          GoRoute(
            path: HomeScreen.routerName,
            builder: (_, __) => const HomeScreen(),
          ),
          GoRoute(
            path: BagScreen.routerName,
            builder: (_, __) => const BagScreen(),
          ),
          GoRoute(
            path: OrdersScreen.routerName,
            builder: (_, __) => const OrdersScreen(),
          ),
          GoRoute(
            path: NotesScreen.routerName,
            builder: (_, __) => const NotesScreen(),
          ),
          GoRoute(
            path: SettingScreen.routerName,
            builder: (_, __) => const SettingScreen(),
          ),

          // GoRoute(path: '/profile', builder: (_, __) => const ProfileScreen()),
        ],
      ),
    ],
  );
});

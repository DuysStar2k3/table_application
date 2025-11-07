import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';
import 'package:test_application/presentation/screens/bag_screen.dart';
import 'package:test_application/presentation/screens/home_screen.dart';
import 'package:test_application/presentation/screens/notes_screen.dart';
import 'package:test_application/presentation/screens/orders_screen.dart';
import 'package:test_application/presentation/screens/setting_screen.dart';

class MainScaffold extends StatefulWidget {
  final Widget child;
  const MainScaffold({super.key, required this.child});

  @override
  State<MainScaffold> createState() => _MainScaffoldState();
}

class _MainScaffoldState extends State<MainScaffold> {
  int getCurrentIndex() {
    final location = GoRouterState.of(context).uri.path;
    if (location.startsWith(BagScreen.routerName)) return 1;
    if (location.startsWith(OrdersScreen.routerName)) return 2;
    if (location.startsWith(NotesScreen.routerName)) return 3;
    if (location.startsWith(SettingScreen.routerName)) return 4;
    return 0; // /home hoặc mặc định
  }

  void onTab(int index) {
    switch (index) {
      case 0:
        context.go(HomeScreen.routerName);
        break;
      case 1:
        context.go(BagScreen.routerName);
        break;
      case 2:
        context.go(OrdersScreen.routerName);
        break;
      case 3:
        context.go(NotesScreen.routerName);
        break;
      case 4:
        context.go(SettingScreen.routerName);
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final currentIndex = getCurrentIndex();

    return Scaffold(
      body: widget.child, // page từ GoRouter
      bottomNavigationBar: Container(
        height: 70,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _navItem(Iconsax.home_2, 0, currentIndex),
            _navItem(Iconsax.bag_2, 1, currentIndex),
            _navItem(Iconsax.chart_21, 2, currentIndex),
            _navItem(Iconsax.note_text, 3, currentIndex),
            _navItem(Icons.settings, 4, currentIndex),
          ],
        ),
      ),
      floatingActionButton: Transform.translate(
        offset: const Offset(0, -50),
        child: FloatingActionButton(
          onPressed: () {},
          backgroundColor: Colors.blue,
          elevation: 6,
          shape: const CircleBorder(),
          child: const Icon(Icons.add, size: 30),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }

  Widget _navItem(IconData icon, int index, int currentIndex) {
    final selected = currentIndex == index;
    return InkWell(
      onTap: () => onTab(index),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 28, color: selected ? Colors.blue : Colors.grey),
          const SizedBox(height: 3),
          CircleAvatar(
            radius: 3,
            backgroundColor: selected ? Colors.blue : Colors.transparent,
          ),
        ],
      ),
    );
  }
}

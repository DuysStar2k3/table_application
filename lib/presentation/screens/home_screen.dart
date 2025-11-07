// lib/presentation/screens/home_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:iconsax/iconsax.dart';
import 'package:test_application/core/constants/app_constants.dart';
import 'package:test_application/presentation/widgets/table_section.dart';
import '../providers/auth_provider.dart';
import '../providers/table_provider.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});
  static const String routerName = '/home';
  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final int _currentPage = 0;
  final int _itemsPerPage = 9;

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(authProvider).user;
    final tables = ref.watch(tableProvider);

    (tables.length / _itemsPerPage).ceil();
    final start = _currentPage * _itemsPerPage;
    final end = (start + _itemsPerPage).clamp(0, tables.length);
    tables.sublist(start, end);

    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      appBar: _buildAppBar(user?.name ?? 'Khách'),
      body: RefreshIndicator(
        onRefresh: () async => ref.refresh(tableProvider),
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            // Trong build() của HomeScreen
            children: [
              const RevenueBanner(),
              const TableSection(), // TÁCH RIÊNG
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(String name) {
    return PreferredSize(
      preferredSize: const Size.fromHeight(100),
      child: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        flexibleSpace: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                const SizedBox(height: 8),
                Row(
                  children: [
                    SvgPicture.asset('assets/svg/logo.svg', height: 30),
                    const Spacer(),
                    const Icon(
                      Iconsax.notification,
                      size: 26,
                      color: AppConstants.dark,
                    ),
                    const SizedBox(width: 16),
                    SvgPicture.asset('assets/svg/search.svg', height: 26),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Xin chào!',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: AppConstants.dark,
                            ),
                          ),
                          Text(
                            name,
                            style: const TextStyle(
                              fontSize: 14,
                              color: AppConstants.dark,
                            ),
                          ),
                        ],
                      ),
                    ),
                    GestureDetector(
                      onTap: () => _showRevenueSheet(),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              const Text(
                                'Doanh thu hôm nay',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: AppConstants.dark,
                                ),
                              ),
                              const SizedBox(width: 8),
                              const Icon(
                                Icons.keyboard_arrow_down,
                                size: 20,
                                color: AppConstants.dark,
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              const Text(
                                '12.560.000đ',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: AppConstants.pink,
                                ),
                              ),
                              const SizedBox(width: 4),
                              const Icon(
                                Icons.arrow_upward,
                                size: 18,
                                color: AppConstants.pink,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showRevenueSheet() => showModalBottomSheet(
    context: context,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (_) => const _RevenueSheet(),
  );
}

// ==================== CÁC WIDGET CON (GIỮ NGUYÊN) ====================

class RevenueBanner extends StatelessWidget {
  const RevenueBanner({super.key});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Row(
        children: [
          const Text('DH1209034556', style: TextStyle(fontSize: 13)),
          const Spacer(),
          const Text('12:30:40', style: TextStyle(fontSize: 13)),
          const Spacer(),
          Text(
            '+ 50.000đ',
            style: TextStyle(
              color: Colors.pinkAccent,
              fontSize: 13,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Spacer(),
        ],
      ),
    );
  }
}

class _RevenueSheet extends StatelessWidget {
  const _RevenueSheet();
  @override
  Widget build(BuildContext context) {
    final opts = ['Hôm nay', 'Hôm qua', '7 ngày', 'Tháng này'];
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Doanh thu',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            ...opts.map(
              (o) => RadioListTile(
                title: Text(o),
                value: o,
                groupValue: 'Hôm nay',
                activeColor: AppConstants.pink,
                onChanged: (_) => Navigator.pop(context),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

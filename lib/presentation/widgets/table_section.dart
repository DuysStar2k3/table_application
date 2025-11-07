// table_section.dart

import 'package:dotted_line/dotted_line.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:iconsax/iconsax.dart';
import 'package:test_application/core/constants/app_constants.dart';
// GIẢ SỬ ĐÃ CÓ FILE table_entity.dart & table_provider.dart
import 'package:test_application/domain/entities/table_entity.dart';
import 'package:test_application/presentation/providers/table_provider.dart';
import 'package:test_application/presentation/widgets/table_card.dart';

class TableSection extends ConsumerStatefulWidget {
  const TableSection({super.key});

  @override
  ConsumerState<TableSection> createState() => _TableSectionState();
}

class _TableSectionState extends ConsumerState<TableSection> {
  late final PageController _pageController;
  int _currentPage = 0;
  final int _itemsPerPage = 9;

  TableEntity? _selectedTable;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _pageController.addListener(_onPageChanged);
  }

  @override
  void dispose() {
    _pageController.removeListener(_onPageChanged);
    _pageController.dispose();
    super.dispose();
  }

  void _onPageChanged() {
    final page = (_pageController.page?.round() ?? 0);
    if (page != _currentPage) {
      setState(() => _currentPage = page);
    }
  }

  // Logic chọn/bỏ chọn bàn
  void _toggleTable(TableEntity table) {
    setState(() {
      if (_selectedTable == table) {
        _selectedTable = null; // bấm lại bỏ chọn
      } else {
        _selectedTable = table; // chọn mới
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    // SỬ DỤNG WATCH ĐỂ LẤY DỮ LIỆU
    final tables = ref.watch(tableProvider);
    final totalPages = (tables.length / _itemsPerPage).ceil();

    final orders = [
      {
        'name': 'Nguyễn Thị Lan',
        'time': '14:40',
        'status': 'Chưa gọi',
        'color': Colors.red,
      },
      {
        'name': 'Hoàng Tuấn Nam',
        'time': '14:44',
        'status': 'Đủ món',
        'color': Colors.green.shade600,
      },
      {
        'name': 'Trần Minh Anh',
        'time': '14:52',
        'status': 'Chờ món',
        'color': Colors.orange.shade600,
      },
    ];

    return Container(
      color: Colors.white,
      child: Column(
        children: [
          _buildHeader(),
          // AspectRatio giúp PageView có chiều cao cố định (tránh lỗi Unbounded)
          AspectRatio(
            aspectRatio: 1.03,
            child: PageView.builder(
              controller: _pageController,
              itemCount: totalPages,
              itemBuilder: (ctx, page) {
                final start = page * _itemsPerPage;
                final end = (start + _itemsPerPage).clamp(0, tables.length);
                final pageTables = tables.sublist(start, end);
                return _buildGrid(pageTables);
              },
            ),
          ),
          const SizedBox(height: 16),
          _buildPageIndicator(totalPages),
          const SizedBox(height: 16),
          _buildNewOrdersSection(orders),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    const Color blue = Color(0xFF3B82F6);
    const Color dark = Color(0xFF1E293B);

    return Padding(
      padding: const EdgeInsets.only(left: 20),
      child: Row(
        children: [
          const Text(
            'Danh sách bàn',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: dark,
            ),
          ),
          const Spacer(),
          TextButton.icon(
            onPressed: _showAreaSheet,
            icon: Icon(Iconsax.filter, size: 20, color: blue),
            label: const Text(
              'Tất cả khu vực',
              style: TextStyle(color: blue, fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGrid(List<TableEntity> pageTables) {
    return GridView.builder(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        childAspectRatio: 0.99,
        crossAxisSpacing: 7,
        mainAxisSpacing: 7,
      ),
      itemCount: pageTables.length,
      itemBuilder: (context, index) {
        final table = pageTables[index];
        final isSelected = _selectedTable == table;

        return TableCard(
          table: table,
          isSelected: isSelected,
          onTap: () => _toggleTable(table),
        );
      },
    );
  }

  Widget _buildPageIndicator(int totalPages) {
    const Color blue = Color(0xFF3B82F6);

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(totalPages, (i) {
        return GestureDetector(
          onTap: () {
            _pageController.animateToPage(
              i,
              duration: const Duration(milliseconds: 300),
              curve: Curves.ease,
            );
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            margin: const EdgeInsets.symmetric(horizontal: 4),
            width: i == _currentPage ? 8 : 8, // Hiệu ứng to ra
            height: 8,
            decoration: BoxDecoration(
              color: i == _currentPage ? blue : Colors.grey.shade300,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        );
      }),
    );
  }

  Widget _buildNewOrdersSection(List<Map<String, dynamic>> orders) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text(
                'Đơn mới',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppConstants.dark,
                ),
              ),
              const Spacer(),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Row(
                    children: [
                      Text(
                        'Ca 14h - 20h',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppConstants.dark,
                        ),
                      ),
                      const SizedBox(width: 4),
                      const Icon(Icons.keyboard_arrow_down, size: 20),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Text(
                        '12.560.000đ',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: AppConstants.pink,
                        ),
                      ),
                      const SizedBox(width: 4),
                      const Icon(
                        Icons.arrow_upward,
                        size: 16,
                        color: AppConstants.blue,
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          const DottedLine(
            dashLength: 6,
            dashGapLength: 3,
            dashColor: Colors.grey,
          ),
          const SizedBox(height: 12),
          ...orders.map(
            (o) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Row(
                children: [
                  Expanded(
                    flex: 4,
                    child: Text(
                      o['name'] as String,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 3,
                    child: Text(
                      o['time'] as String,
                      textAlign: TextAlign.right,
                      style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                    ),
                  ),
                  Expanded(
                    flex: 3,
                    child: Text(
                      o['status'] as String,
                      textAlign: TextAlign.right,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: o['color'] as Color,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showAreaSheet() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => const _AreaSheet(),
    );
  }
}

class _AreaSheet extends StatelessWidget {
  const _AreaSheet();

  @override
  Widget build(BuildContext context) {
    const Color blue = Color(0xFF3B82F6);
    final areas = ['Tất cả khu vực', 'Tầng 1', 'Tầng 2', 'Khu VIP'];
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Chọn khu vực',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            ...areas.map(
              (a) => ListTile(
                title: Text(a, style: const TextStyle(fontSize: 16)),
                trailing: a == 'Tất cả khu vực'
                    ? const Icon(Icons.check, color: blue)
                    : null,
                onTap: () => Navigator.pop(context),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

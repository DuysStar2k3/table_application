import 'package:flutter/material.dart';
import 'package:test_application/core/constants/app_constants.dart';
import '../../domain/entities/table_entity.dart';

class TableCard extends StatelessWidget {
  final TableEntity table;
  final bool isSelected;
  final VoidCallback onTap;

  const TableCard({
    super.key,
    required this.table,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        clipBehavior: Clip.none, // ✅ Cho phép tràn ra khỏi container
        // margin: const EdgeInsets.only(top: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? AppConstants.blue : Colors.grey.shade300,
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Stack(
          clipBehavior: Clip.none, // ✅ Quan trọng
          children: [
            /// Nội dung chính
            Positioned.fill(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Spacer(),
                  Text(
                    'Bàn ${table.id}',
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Spacer(),
                  if (table.startTime != null)
                    Text(
                      table.startTime!,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: AppConstants.dark,
                      ),
                    ),

                  Spacer(),

                  Text(
                    _statusText,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: _statusColor,
                    ),
                  ),

                  Spacer(),

                  if (table.total != null)
                    Text(
                      table.total!,
                      style: TextStyle(
                        fontSize: 12,
                        color: AppConstants.grey,
                        decoration: table.status == TableStatus.empty
                            ? TextDecoration.lineThrough
                            : null,
                      ),
                    ),

                  Spacer(),
                ],
              ),
            ),

            if (isSelected)
              Positioned(
                top: -6,
                right: -6,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: AppConstants.blue,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.check, size: 10, color: Colors.white),
                ),
              ),
          ],
        ),
      ),
    );
  }

  // --- Status Text ---
  String get _statusText => switch (table.status) {
    TableStatus.empty => 'Bàn trống',
    TableStatus.waiting => 'Chưa gọi',
    TableStatus.serving => 'Chờ món',
    TableStatus.done => 'Đủ món',
  };

  // --- Status Color ---
  Color get _statusColor => switch (table.status) {
    TableStatus.empty => Color(0xFFFFB800),
    TableStatus.waiting => Color(0xFFD60016),
    TableStatus.serving => Color(0xFFFF7A00),
    TableStatus.done => Color(0xFF1BC100),
  };
}

// lib/presentation/providers/table_provider.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/table_entity.dart';

final tableProvider = Provider<List<TableEntity>>((ref) {
  return List.generate(30, (i) {
    final id = (i + 1).toString().padLeft(2, '0');
    final statuses = [
      TableStatus.empty,
      TableStatus.waiting,
      TableStatus.serving,
      TableStatus.done,
    ]..shuffle();
    final status = statuses[0];
    return TableEntity(
      id: id,
      name: 'Bàn $id',
      status: status,
      startTime: status == TableStatus.empty ? null : '11:30',
      total: status == TableStatus.serving || status == TableStatus.done
          ? '120.000đ'
          : null,
    );
  });
});

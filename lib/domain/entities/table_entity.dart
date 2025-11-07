// lib/domain/entities/table_entity.dart
enum TableStatus { empty, waiting, serving, done }

class TableEntity {
  final String id;
  final String name;
  final TableStatus status;
  final String? startTime;
  final String? total;

  const TableEntity({
    required this.id,
    required this.name,
    required this.status,
    this.startTime,
    this.total,
  });
}
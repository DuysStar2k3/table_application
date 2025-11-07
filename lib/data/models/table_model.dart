// lib/data/models/table_model.dart
import '../../domain/entities/table_entity.dart';

class TableModel extends TableEntity {
  const TableModel({
    required super.id,
    required super.name,
    required super.status,
    super.startTime,
    super.total,
  });

  factory TableModel.fromJson(Map<String, dynamic> json) {
    return TableModel(
      id: json['id'],
      name: json['name'],
      status: TableStatus.values.firstWhere((s) => s.name == json['status']),
      startTime: json['startTime'],
      total: json['total'],
    );
  }
}
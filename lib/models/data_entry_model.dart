import 'package:cloud_firestore/cloud_firestore.dart';

class DataEntry {
  final String? id;
  final String category;
  final double value;
  final DateTime timestamp;
  final String enteredBy;

  DataEntry({
    this.id,
    required this.category,
    required this.value,
    required this.timestamp,
    required this.enteredBy,
  });

  Map<String, dynamic> toMap() {
    return {
      'category': category,
      'value': value,
      'timestamp': timestamp,
      'enteredBy': enteredBy,
    };
  }

  factory DataEntry.fromMap(String id, Map<String, dynamic> map) {
    return DataEntry(
      id: id,
      category: map['category'],
      value: map['value'].toDouble(),
      timestamp: (map['timestamp'] as Timestamp).toDate(),
      enteredBy: map['enteredBy'],
    );
  }
}

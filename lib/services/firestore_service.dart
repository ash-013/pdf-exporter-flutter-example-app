import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:pdf_exporter_app/models/data_entry_model.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Add data entry
  Future<void> addDataEntry(DataEntry entry) async {
    await _db.collection('dataEntries').add(entry.toMap());
  }

  // Get all data entries
  Stream<List<DataEntry>> getDataEntries() {
    return _db
        .collection('dataEntries')
        .orderBy('timestamp', descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => DataEntry.fromMap(doc.id, doc.data()))
              .toList(),
        );
  }

  // Get data for specific date range
  Future<List<DataEntry>> getDataByDateRange(
    DateTime start,
    DateTime end,
  ) async {
    final snapshot = await _db
        .collection('dataEntries')
        .where('timestamp', isGreaterThanOrEqualTo: start)
        .where('timestamp', isLessThanOrEqualTo: end)
        .get();

    return snapshot.docs
        .map((doc) => DataEntry.fromMap(doc.id, doc.data()))
        .toList();
  }
}

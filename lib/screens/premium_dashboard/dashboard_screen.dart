import 'package:flutter/material.dart';
import 'package:open_file/open_file.dart';
import 'package:pdf_exporter_app/models/data_entry_model.dart';
import 'package:pdf_exporter_app/services/firestore_service.dart';
import 'package:pdf_exporter_app/services/pdf_service.dart';

class PremiumDashboardScreen extends StatelessWidget {
  final FirestoreService _firestoreService = FirestoreService();
  final PDFService _pdfService = PDFService();

  PremiumDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Premium Dashboard'),
        actions: [
          IconButton(
            icon: Icon(Icons.picture_as_pdf),
            onPressed: () => _exportToPDF(context),
          ),
        ],
      ),
      body: StreamBuilder<List<DataEntry>>(
        stream: _firestoreService.getDataEntries(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return Center(child: CircularProgressIndicator());
          }

          final data = snapshot.data!;
          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) {
              final entry = data[index];
              return ListTile(
                title: Text(entry.category),
                subtitle: Text(entry.timestamp.toString()),
                trailing: Text('\$${entry.value.toStringAsFixed(2)}'),
              );
            },
          );
        },
      ),
    );
  }

  Future<void> _exportToPDF(BuildContext context) async {
    try {
      // Show loading
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => Center(child: CircularProgressIndicator()),
      );

      // Get data
      final data = await _firestoreService.getDataByDateRange(
        DateTime.now().subtract(Duration(days: 30)),
        DateTime.now(),
      );

      // Generate PDF
      final file = await _pdfService.generatePDFReport(data);

      if (context.mounted) {
        Navigator.pop(context); // Close loading

        // Show success message
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('PDF saved to: ${file.path}'),
            action: SnackBarAction(
              label: 'Open',
              onPressed: () => OpenFile.open(file.path),
            ),
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error: $e')));
      }
    }
  }
}

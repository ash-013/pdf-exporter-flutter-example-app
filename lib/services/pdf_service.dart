import 'dart:io';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:path_provider/path_provider.dart';
import 'package:pdf_exporter_app/models/data_entry_model.dart';
import 'package:permission_handler/permission_handler.dart';

class PDFService {
  Future<File> generatePDFReport(List<DataEntry> data) async {
    final pdf = pw.Document();

    // Calculate statistics
    final totalValue = data.fold(0.0, (sum, item) => sum + item.value);
    final categoryData = _groupByCategory(data);

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        build: (context) => [
          // Title
          pw.Header(
            level: 0,
            child: pw.Text(
              'Data Report',
              style: pw.TextStyle(fontSize: 24, fontWeight: pw.FontWeight.bold),
            ),
          ),
          pw.SizedBox(height: 20),

          // Summary Section
          pw.Container(
            padding: pw.EdgeInsets.all(10),
            decoration: pw.BoxDecoration(
              border: pw.Border.all(color: PdfColors.blue),
              borderRadius: pw.BorderRadius.circular(5),
            ),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text(
                  'Summary',
                  style: pw.TextStyle(
                    fontSize: 18,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.SizedBox(height: 10),
                pw.Text('Total Entries: ${data.length}'),
                pw.Text('Total Value: ${totalValue.toStringAsFixed(2)}'),
                pw.Text(
                  'Date Range: ${data.last.timestamp.toString().split(' ')[0]} to ${data.first.timestamp.toString().split(' ')[0]}',
                ),
              ],
            ),
          ),
          pw.SizedBox(height: 20),

          // Bar Chart
          pw.Text(
            'Category Breakdown',
            style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 10),
          _buildBarChart(categoryData),
          pw.SizedBox(height: 20),

          // Pie Chart
          pw.Text(
            'Distribution',
            style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 10),
          _buildPieChart(categoryData),
          pw.SizedBox(height: 20),

          // Data Table
          pw.Text(
            'Detailed Data',
            style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 10),
          _buildDataTable(data),
        ],
      ),
    );

    // Save PDF
    return await _savePDF(pdf);
  }

  Map<String, double> _groupByCategory(List<DataEntry> data) {
    final Map<String, double> categoryData = {};
    for (var entry in data) {
      categoryData[entry.category] =
          (categoryData[entry.category] ?? 0) + entry.value;
    }
    return categoryData;
  }

  pw.Widget _buildBarChart(Map<String, double> data) {
    return pw.Container(
      height: 200,
      padding: pw.EdgeInsets.all(10),
      decoration: pw.BoxDecoration(
        border: pw.Border.all(color: PdfColors.grey),
      ),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text(
            'Category Values:',
            style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 10),
          ...data.entries.map(
            (entry) => pw.Container(
              margin: pw.EdgeInsets.only(bottom: 5),
              child: pw.Row(
                children: [
                  pw.Container(width: 100, child: pw.Text(entry.key)),
                  pw.Expanded(
                    child: pw.Container(
                      height: 20,
                      decoration: pw.BoxDecoration(color: PdfColors.blue),
                      width:
                          (entry.value /
                              data.values.reduce((a, b) => a > b ? a : b)) *
                          200,
                    ),
                  ),
                  pw.SizedBox(width: 10),
                  pw.Text('\$${entry.value.toStringAsFixed(2)}'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  pw.Widget _buildPieChart(Map<String, double> data) {
    final total = data.values.reduce((a, b) => a + b);

    return pw.Container(
      height: 200,
      padding: pw.EdgeInsets.all(10),
      decoration: pw.BoxDecoration(
        border: pw.Border.all(color: PdfColors.grey),
      ),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text(
            'Distribution:',
            style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 10),
          ...data.entries.map(
            (entry) => pw.Container(
              margin: pw.EdgeInsets.only(bottom: 5),
              child: pw.Row(
                children: [
                  pw.Container(
                    width: 15,
                    height: 15,
                    decoration: pw.BoxDecoration(
                      color: PdfColors.blue,
                      shape: pw.BoxShape.circle,
                    ),
                  ),
                  pw.SizedBox(width: 10),
                  pw.Text(
                    '${entry.key}: ${((entry.value / total) * 100).toStringAsFixed(1)}%',
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  pw.Widget _buildDataTable(List<DataEntry> data) {
    return pw.TableHelper.fromTextArray(
      headers: ['Category', 'Value', 'Date'],
      data: data
          .map(
            (entry) => [
              entry.category,
              entry.value.toStringAsFixed(2),
              entry.timestamp.toString().split(' ')[0],
            ],
          )
          .toList(),
      headerStyle: pw.TextStyle(fontWeight: pw.FontWeight.bold),
      cellAlignment: pw.Alignment.centerLeft,
    );
  }

  Future<File> _savePDF(pw.Document pdf) async {
    // Request storage permission
    if (await Permission.storage.request().isGranted ||
        await Permission.manageExternalStorage.request().isGranted) {
      Directory? directory;

      if (Platform.isAndroid) {
        directory = Directory('/storage/emulated/0/Download');
        if (!await directory.exists()) {
          directory = await getExternalStorageDirectory();
        }
      } else {
        directory = await getApplicationDocumentsDirectory();
      }

      final String fileName =
          'report_${DateTime.now().millisecondsSinceEpoch}.pdf';
      final File file = File('${directory!.path}/$fileName');

      await file.writeAsBytes(await pdf.save());
      return file;
    } else {
      throw Exception('Storage permission denied');
    }
  }
}

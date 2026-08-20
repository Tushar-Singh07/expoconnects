import 'dart:io';
import 'package:csv/csv.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:printing/printing.dart';
import '../../data/models/lead_model.dart';

class CsvExportService {
  static Future<void> exportLeadsToCsv(List<LeadModel> leads, String companyName) async {
    List<List<dynamic>> rows = [];

    // Header
    rows.add([
      "Visitor Name",
      "Email",
      "Status",
      "Captured Date",
      "Captured Time"
    ]);

    // Data
    for (var lead in leads) {
      rows.add([
        lead.visitor.name,
        lead.visitor.email,
        lead.status.name.toUpperCase(),
        DateFormat('yyyy-MM-dd').format(lead.capturedAt),
        DateFormat('hh:mm a').format(lead.capturedAt),
      ]);
    }

    String csvData = const ListToCsvConverter().convert(rows);
    final String timestamp = DateFormat('yyyyMMdd_HHmm').format(DateTime.now());
    final String filename = "${companyName.replaceAll(' ', '_')}_Leads_$timestamp.csv";

    // Since we are in a mobile/web context, we can use printing package to "share/save" the file
    // across platforms or save to temporary directory.
    
    final directory = await getTemporaryDirectory();
    final File file = File("${directory.path}/$filename");
    await file.writeAsString(csvData);

    // Use printing to share/save the file
    await Printing.sharePdf(
      bytes: await file.readAsBytes(),
      filename: filename,
    );
  }
}

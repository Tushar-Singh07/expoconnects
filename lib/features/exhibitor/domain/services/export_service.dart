import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:intl/intl.dart';
import '../../data/models/lead_model.dart';

class ExportService {
  static Future<void> exportLeadsToPdf(List<LeadModel> leads, String companyName) async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        build: (pw.Context context) {
          return [
            pw.Header(
              level: 0,
              child: pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Text('ExpoConnect - Lead Report', style: pw.TextStyle(fontSize: 24, fontWeight: pw.FontWeight.bold)),
                  pw.Text(DateFormat('MMM dd, yyyy').format(DateTime.now())),
                ],
              ),
            ),
            pw.SizedBox(height: 20),
            pw.Text('Exhibitor: $companyName', style: pw.TextStyle(fontSize: 18)),
            pw.Text('Total Leads Captured: ${leads.length}'),
            pw.SizedBox(height: 30),
            pw.Table.fromTextArray(
              headers: ['Name', 'Email', 'Status', 'Captured At', 'Notes'],
              data: leads.map((lead) => [
                lead.visitor.name,
                lead.visitor.email,
                lead.status.name.toUpperCase(),
                DateFormat('MMM dd, hh:mm a').format(lead.capturedAt),
                lead.notes ?? '',
              ]).toList(),
              headerStyle: pw.TextStyle(fontWeight: pw.FontWeight.bold),
              headerDecoration: const pw.BoxDecoration(color: PdfColors.grey300),
              cellHeight: 30,
              cellAlignments: {
                0: pw.Alignment.centerLeft,
                1: pw.Alignment.centerLeft,
                2: pw.Alignment.center,
                3: pw.Alignment.center,
                4: pw.Alignment.centerLeft,
              },
            ),
          ];
        },
      ),
    );

    await Printing.layoutPdf(
      onLayout: (PdfPageFormat format) async => pdf.save(),
      name: 'leads_report_${companyName.replaceAll(' ', '_')}.pdf',
    );
  }
}

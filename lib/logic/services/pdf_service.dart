import 'dart:typed_data';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import '../../domain/models/project.dart';
import 'package:intl/intl.dart';

class PdfService {
  /// Proje raporunu oluştur ve paylaş/yazdır
  Future<void> generateAndShareReport(Project project) async {
    final pdf = pw.Document();
    
    // Font yükleme (Türkçe karakterler için gerekli olabilir, varsayılan fontu deniyoruz)
    // Gerçek uygulamada google_fonts veya asset fontu yüklenmeli
    final theme = pw.ThemeData.withFont(
      base: await PdfGoogleFonts.robotoRegular(),
      bold: await PdfGoogleFonts.robotoBold(),
    );

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        theme: theme,
        build: (context) => [
          _buildHeader(project),
          pw.SizedBox(height: 20),
          _buildSummary(project),
          pw.SizedBox(height: 20),
          _buildPartsTable(project),
          pw.SizedBox(height: 20),
          _buildFooter(project),
        ],
      ),
    );

    // PDF'i paylaş/yazdır
    await Printing.sharePdf(
      bytes: await pdf.save(),
      filename: 'woodcut_${project.name.replaceAll(' ', '_')}.pdf',
    );
  }

  pw.Widget _buildHeader(Project project) {
    final dateFormatter = DateFormat('dd.MM.yyyy HH:mm');
    return pw.Row(
      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Text(
              'WoodCut',
              style: pw.TextStyle(
                fontSize: 24,
                fontWeight: pw.FontWeight.bold,
                color: PdfColors.brown900,
              ),
            ),
            pw.Text(
              'Kesim Optimizasyon Raporu',
              style: const pw.TextStyle(fontSize: 14, color: PdfColors.grey700),
            ),
          ],
        ),
        pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.end,
          children: [
            pw.Text(
              project.name,
              style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold),
            ),
            pw.Text(
              project.createdAt != null 
                  ? dateFormatter.format(project.createdAt!)
                  : '-',
              style: const pw.TextStyle(fontSize: 12),
            ),
          ],
        ),
      ],
    );
  }

  pw.Widget _buildSummary(Project project) {
    final plate = project.plate;
    final plan = project.cuttingPlan;
    
    return pw.Container(
      padding: const pw.EdgeInsets.all(10),
      decoration: pw.BoxDecoration(
        border: pw.Border.all(color: PdfColors.grey400),
        borderRadius: pw.BorderRadius.circular(8),
        color: PdfColors.grey100,
      ),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceAround,
        children: [
          _buildSummaryItem(
            'Plaka Boyutu', 
            '${plate.width.toInt()} x ${plate.height.toInt()} mm'
          ),
          _buildSummaryItem(
            'Kullanılan Plaka', 
            plan?.totalPlatesUsed.toString() ?? '0'
          ),
          _buildSummaryItem(
            'Toplam Maliyet', 
            '${plan?.totalCost.toStringAsFixed(2) ?? '0'} TL'
          ),
          _buildSummaryItem(
            'Verimlilik', 
            '%${(plan?.efficiency ?? 0).toStringAsFixed(1)}'
          ),
        ],
      ),
    );
  }

  pw.Widget _buildSummaryItem(String label, String value) {
    return pw.Column(
      children: [
        pw.Text(label, style: pw.TextStyle(fontSize: 10, color: PdfColors.grey600)),
        pw.SizedBox(height: 4),
        pw.Text(value, style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold)),
      ],
    );
  }

  pw.Widget _buildPartsTable(Project project) {
    return pw.TableHelper.fromTextArray(
      headers: ['Parça Adı', 'Adet', 'Net Ölçü (mm)', 'Kenar Bantları'],
      data: project.parts.map((part) => [
        part.type.displayName,
        part.quantity.toString(),
        '${part.finalWidth.toInt()} x ${part.finalHeight.toInt()}',
        part.edgeBandText, // Part modeline eklediğimiz helper
      ]).toList(),
      headerStyle: pw.TextStyle(fontWeight: pw.FontWeight.bold, color: PdfColors.white),
      headerDecoration: const pw.BoxDecoration(color: PdfColors.brown),
      rowDecoration: const pw.BoxDecoration(
        border: pw.Border(bottom: pw.BorderSide(color: PdfColors.grey300, width: 0.5)),
      ),
      cellAlignment: pw.Alignment.centerLeft,
      cellAlignments: {
        1: pw.Alignment.center,
        2: pw.Alignment.center,
      },
      cellPadding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 6),
    );
  }
  
  pw.Widget _buildFooter(Project project) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.center,
      children: [
        pw.Divider(color: PdfColors.grey300),
        pw.SizedBox(height: 10),
        pw.Text(
          'WoodCut ile oluşturulmuştur',
          style: const pw.TextStyle(fontSize: 10, color: PdfColors.grey500),
        ),
      ],
    );
  }
}

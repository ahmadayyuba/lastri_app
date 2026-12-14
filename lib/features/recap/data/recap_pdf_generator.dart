import 'dart:typed_data';

import 'package:intl/intl.dart';
import 'package:lastri_app/core/constants/app_strings.dart';
import 'package:lastri_app/features/recap/domain/monthly_recap_entity.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

class RecapPdfGenerator {
  const RecapPdfGenerator();

  String _formatCurrency(int amount) {
    return 'Rp ${NumberFormat('#,###', 'id_ID').format(amount)}';
  }

  Future<Uint8List> generate(MonthlyRecapEntity recap) async {
    final doc = pw.Document();
    final dateFormat = DateFormat('dd/MM/yyyy');

    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(32),
        build: (context) => [
          _buildHeader(recap),
          pw.SizedBox(height: 16),
          _buildSummaryRow(recap),
          pw.SizedBox(height: 20),
          pw.Text(
            AppStrings.recapCategorySectionTitle,
            style: pw.TextStyle(fontSize: 13, fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 8),
          pw.TableHelper.fromTextArray(
            headerStyle: pw.TextStyle(
              fontSize: 10,
              fontWeight: pw.FontWeight.bold,
              color: PdfColors.white,
            ),
            headerDecoration: const pw.BoxDecoration(color: PdfColors.blue800),
            cellStyle: const pw.TextStyle(fontSize: 10),
            headers: const ['Kategori', 'Jumlah Laporan', 'Total Biaya'],
            data: recap.categorySummaries
                .map(
                  (item) => [
                    item.categoryName,
                    '${item.reportCount} ${AppStrings.recapReportCountSuffix}',
                    _formatCurrency(item.totalCost),
                  ],
                )
                .toList(),
          ),
          pw.SizedBox(height: 20),
          pw.Text(
            AppStrings.recapPdfDetailSectionTitle,
            style: pw.TextStyle(fontSize: 13, fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 8),
          pw.TableHelper.fromTextArray(
            headerStyle: pw.TextStyle(
              fontSize: 9,
              fontWeight: pw.FontWeight.bold,
              color: PdfColors.white,
            ),
            headerDecoration: const pw.BoxDecoration(color: PdfColors.grey800),
            cellStyle: const pw.TextStyle(fontSize: 9),
            headers: const [
              'Tanggal',
              'Judul',
              'Kategori',
              'Pelapor',
              'Status',
              'Biaya',
            ],
            data: recap.reports
                .map(
                  (r) => [
                    dateFormat.format(r.reportedAt),
                    r.title,
                    r.assetUnitName != null
                        ? '${r.categoryName} (${r.assetUnitName})'
                        : r.categoryName,
                    r.reporterName,
                    r.status.label,
                    _formatCurrency(r.costAmount),
                  ],
                )
                .toList(),
          ),
        ],
      ),
    );

    return doc.save();
  }

  pw.Widget _buildHeader(MonthlyRecapEntity recap) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          AppStrings.recapPdfInstitutionName,
          style: pw.TextStyle(
            fontSize: 12,
            fontWeight: pw.FontWeight.bold,
            color: PdfColors.blue800,
          ),
        ),
        pw.SizedBox(height: 4),
        pw.Text(
          AppStrings.recapPdfHeaderTitle,
          style: pw.TextStyle(fontSize: 16, fontWeight: pw.FontWeight.bold),
        ),
        pw.SizedBox(height: 4),
        pw.Text(
          'Periode: ${recap.periodLabel}',
          style: const pw.TextStyle(fontSize: 11, color: PdfColors.grey700),
        ),
        pw.Divider(color: PdfColors.grey400),
      ],
    );
  }

  pw.Widget _buildSummaryRow(MonthlyRecapEntity recap) {
    return pw.Container(
      padding: const pw.EdgeInsets.all(12),
      decoration: pw.BoxDecoration(
        color: PdfColors.grey100,
        borderRadius: pw.BorderRadius.circular(6),
      ),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          _summaryCell(AppStrings.recapTotalReportsLabel, '${recap.totalReports}'),
          _summaryCell(
            AppStrings.recapVerifiedCountLabel,
            '${recap.verifiedReports}',
          ),
          _summaryCell(
            AppStrings.recapTotalCostEyebrow,
            _formatCurrency(recap.totalCost),
          ),
        ],
      ),
    );
  }

  pw.Widget _summaryCell(String label, String value) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          label,
          style: const pw.TextStyle(fontSize: 9, color: PdfColors.grey700),
        ),
        pw.SizedBox(height: 2),
        pw.Text(
          value,
          style: pw.TextStyle(fontSize: 12, fontWeight: pw.FontWeight.bold),
        ),
      ],
    );
  }
}

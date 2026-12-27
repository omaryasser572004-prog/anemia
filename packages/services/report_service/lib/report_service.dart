import 'dart:typed_data';

import 'package:anemia_core/anemia_core.dart';
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

export 'package:pdf/pdf.dart' show PdfPageFormat;

import 'src/fonts/cairo_font.dart';

class ReportService {
  const ReportService();

  static bool _containsArabic(String text) {
    return RegExp(r'[\u0600-\u06FF\u0750-\u077F\u08A0-\u08FF]').hasMatch(text);
  }

  static pw.Widget _buildTableCell({
    required dynamic data,
    required double fontSize,
    pw.FontWeight fontWeight = pw.FontWeight.normal,
    PdfColor? color,
  }) {
    final text = data?.toString() ?? '';
    final isArabic = _containsArabic(text);
    return pw.Text(
      text,
      textDirection: isArabic ? pw.TextDirection.rtl : pw.TextDirection.ltr,
      textAlign: isArabic ? pw.TextAlign.right : pw.TextAlign.center,
      style: pw.TextStyle(
        fontSize: fontSize,
        fontWeight: fontWeight,
        color: color,
      ),
    );
  }

  static pw.ThemeData _getReportTheme() {
    try {
      final font = getEmbeddedCairoFont();
      return pw.ThemeData.withFont(base: font, bold: font);
    } catch (_) {
      return pw.ThemeData.base();
    }
  }

  Future<void> shareBloodReport({
    required UserEntity user,
    required List<BloodRecordEntity> records,
    PdfPageFormat format = PdfPageFormat.a4,
  }) async {
    await generateBloodReport(
      records,
      user.name ?? '',
      user: user,
      format: format,
    );
  }

  static Future<Uint8List> generateBloodReportPdf(
    List<BloodRecordEntity> records,
    String userName, {
    UserEntity? user,
    PdfPageFormat format = PdfPageFormat.a4,
  }) async {
    final theme = _getReportTheme();
    final pdf = pw.Document(theme: theme);
    final now = DateTime.now();
    final name = user?.name?.isNotEmpty == true ? user!.name! : userName;

    pdf.addPage(
      pw.MultiPage(
        pageFormat: format,
        margin: const pw.EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        build: (pw.Context context) {
          return [
            // Header
            pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Expanded(
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Text(
                        'Anemia Smart Coach - Blood Test Report',
                        style: pw.TextStyle(
                          fontSize: 16,
                          fontWeight: pw.FontWeight.bold,
                          color: PdfColors.red900,
                        ),
                      ),
                      pw.SizedBox(height: 3),
                      pw.Text(
                        'Longitudinal Laboratory CBC & Iron Metabolism History',
                        style: const pw.TextStyle(
                          fontSize: 9,
                          color: PdfColors.grey700,
                        ),
                      ),
                    ],
                  ),
                ),
                pw.Text(
                  DateFormat('yyyy-MM-dd HH:mm').format(now),
                  style: const pw.TextStyle(
                    fontSize: 8.5,
                    color: PdfColors.grey600,
                  ),
                ),
              ],
            ),
            pw.SizedBox(height: 8),
            pw.Divider(color: PdfColors.red800, thickness: 1.2),
            pw.SizedBox(height: 8),

            // Patient Demographics & Profile
            pw.Container(
              padding: const pw.EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 8,
              ),
              decoration: pw.BoxDecoration(
                color: PdfColors.grey100,
                borderRadius: pw.BorderRadius.circular(6),
              ),
              child: pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Expanded(
                    child: pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Text(
                          'Patient Name: $name',
                          textDirection: _containsArabic(name)
                              ? pw.TextDirection.rtl
                              : pw.TextDirection.ltr,
                          style: pw.TextStyle(
                            fontSize: 10.5,
                            fontWeight: pw.FontWeight.bold,
                          ),
                        ),
                        if (user != null && user.email.isNotEmpty) ...[
                          pw.SizedBox(height: 2),
                          pw.Text(
                            'Email: ${user.email}',
                            style: const pw.TextStyle(
                              fontSize: 8.5,
                              color: PdfColors.grey700,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  if (user != null)
                    pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.end,
                      children: [
                        pw.Text(
                          'Age: ${user.age != null ? "${user.age} yrs" : "N/A"}  |  Gender: ${user.gender?.isNotEmpty == true ? user.gender! : "N/A"}',
                          textDirection:
                              user.gender != null &&
                                  _containsArabic(user.gender!)
                              ? pw.TextDirection.rtl
                              : pw.TextDirection.ltr,
                          style: const pw.TextStyle(fontSize: 9),
                        ),
                        if (user.weight != null || user.height != null) ...[
                          pw.SizedBox(height: 2),
                          pw.Text(
                            'Weight: ${user.weight != null ? "${user.weight!.toStringAsFixed(1)} kg" : "N/A"}  |  Height: ${user.height != null ? "${user.height!.toStringAsFixed(0)} cm" : "N/A"}',
                            style: const pw.TextStyle(
                              fontSize: 8.5,
                              color: PdfColors.grey700,
                            ),
                          ),
                        ],
                      ],
                    ),
                ],
              ),
            ),
            pw.SizedBox(height: 12),

            // Complete CBC Data Table
            pw.TableHelper.fromTextArray(
              context: context,
              border: pw.TableBorder.all(color: PdfColors.grey300),
              headerStyle: pw.TextStyle(
                fontSize: 7.5,
                fontWeight: pw.FontWeight.bold,
                color: PdfColors.white,
              ),
              headerDecoration: const pw.BoxDecoration(color: PdfColors.red900),
              cellStyle: const pw.TextStyle(fontSize: 7),
              cellAlignment: pw.Alignment.center,
              headerAlignment: pw.Alignment.center,
              tableWidth: pw.TableWidth.max,
              columnWidths: const {
                0: pw.FlexColumnWidth(1.8),
                1: pw.FlexColumnWidth(1.4),
                2: pw.FlexColumnWidth(1.2),
                3: pw.FlexColumnWidth(1.1),
                4: pw.FlexColumnWidth(1.1),
                5: pw.FlexColumnWidth(1.1),
                6: pw.FlexColumnWidth(1.2),
                7: pw.FlexColumnWidth(1.1),
                8: pw.FlexColumnWidth(1.3),
                9: pw.FlexColumnWidth(1.3),
                10: pw.FlexColumnWidth(2.0),
              },
              cellPadding: const pw.EdgeInsets.symmetric(
                horizontal: 2,
                vertical: 3.5,
              ),
              cellBuilder: (index, data, rowNum) => _buildTableCell(
                data: data,
                fontSize: 7,
              ),
              data: <List<String>>[
                <String>[
                  'Date',
                  'Hb (g/dL)',
                  'RBC (M/uL)',
                  'HCT (%)',
                  'MCV (fL)',
                  'MCH (pg)',
                  'MCHC (g/dL)',
                  'RDW (%)',
                  'Ferritin (ng/mL)',
                  'B12 (pg/mL)',
                  'Notes',
                ],
                ...records.map(
                  (r) => [
                    DateFormat('yyyy-MM-dd').format(r.date),
                    r.hemoglobin > 0 ? r.hemoglobin.toStringAsFixed(1) : '-',
                    r.rbc > 0 ? r.rbc.toStringAsFixed(1) : '-',
                    r.hct > 0 ? '${r.hct.toStringAsFixed(1)}%' : '-',
                    r.mcv > 0 ? r.mcv.toStringAsFixed(1) : '-',
                    r.mch > 0 ? r.mch.toStringAsFixed(1) : '-',
                    r.mchc > 0 ? r.mchc.toStringAsFixed(1) : '-',
                    r.rdw > 0 ? '${r.rdw.toStringAsFixed(1)}%' : '-',
                    r.ferritin > 0 ? r.ferritin.toStringAsFixed(0) : '-',
                    r.b12 > 0 ? r.b12.toStringAsFixed(0) : '-',
                    r.notes?.isNotEmpty == true ? r.notes! : '-',
                  ],
                ),
              ],
            ),
            pw.SizedBox(height: 10),

            // Standard Reference Ranges Legend
            pw.Container(
              padding: const pw.EdgeInsets.all(8),
              decoration: pw.BoxDecoration(
                color: PdfColors.grey100,
                borderRadius: pw.BorderRadius.circular(4),
              ),
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text(
                    'Standard Adult Reference Ranges:',
                    style: pw.TextStyle(
                      fontSize: 8,
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),
                  pw.SizedBox(height: 2),
                  pw.Text(
                    'Hemoglobin (Hb): Male 13.0-17.5 g/dL, Female 12.0-15.5 g/dL  |  RBC: 4.2-5.9 M/uL  |  HCT: 37-50%  |  MCV: 80-100 fL  |  MCH: 27-33 pg  |  MCHC: 32-36 g/dL  |  RDW: 11.5-14.5%  |  Ferritin: 15-300 ng/mL  |  Vitamin B12: 200-900 pg/mL',
                    style: const pw.TextStyle(
                      fontSize: 7.5,
                      color: PdfColors.blueGrey800,
                    ),
                  ),
                ],
              ),
            ),

            if (records.isNotEmpty &&
                records.first.mcv > 0 &&
                records.first.rbc > 0) ...[
              pw.SizedBox(height: 6),
              pw.Container(
                padding: const pw.EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 4,
                ),
                decoration: pw.BoxDecoration(
                  color: PdfColors.grey50,
                  border: pw.Border.all(color: PdfColors.grey300, width: 0.5),
                  borderRadius: pw.BorderRadius.circular(4),
                ),
                child: pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  children: [
                    pw.Text(
                      'Latest Mentzer Index (MCV/RBC): ${(records.first.mcv / records.first.rbc).toStringAsFixed(1)}',
                      style: pw.TextStyle(
                        fontSize: 8,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                    pw.Text(
                      (records.first.mcv / records.first.rbc) < 13.0
                          ? '< 13.0: Thalassemia Trait suspicion'
                          : '>= 13.0: Iron Deficiency pattern',
                      style: const pw.TextStyle(
                        fontSize: 8,
                        color: PdfColors.blueGrey700,
                      ),
                    ),
                  ],
                ),
              ),
            ],
            pw.SizedBox(height: 12),
            pw.Text(
              'Disclaimer: Values reflect patient-entered and OCR-scanned laboratory test results stored in Anemia Smart Coach. This summary is intended for personal health tracking and does not replace official laboratory reports.',
              style: const pw.TextStyle(
                fontSize: 7.5,
                color: PdfColors.grey600,
              ),
            ),
          ];
        },
      ),
    );

    return pdf.save();
  }

  static Future<void> generateBloodReport(
    List<BloodRecordEntity> records,
    String userName, {
    UserEntity? user,
    PdfPageFormat format = PdfPageFormat.a4,
  }) async {
    await Printing.layoutPdf(
      onLayout: (PdfPageFormat f) async =>
          generateBloodReportPdf(records, userName, user: user, format: f),
      format: format,
    );
  }

  Future<void> shareComprehensiveDoctorReport({
    required UserEntity user,
    DateTime? aiScanDate,
    int? symptomsCount,
    String? riskLevel,
    List<String>? detectedSymptoms,
    DateTime? opticalScanDate,
    String? opticalScanTarget,
    String? opticalScanPallorGrade,
    double? opticalScanErythemaIndex,
    double? opticalScanRednessRatio,
    double? opticalScanConfidence,
    String? opticalScanHbRange,
    String? opticalScanGeminiAnalysis,
    BloodRecordEntity? latestBloodRecord,
    List<BloodRecordEntity>? allBloodRecords,
    List<MedicineEntity>? activeMedicines,
    PdfPageFormat format = PdfPageFormat.a4,
  }) async {
    final pdfBytes = await generateDoctorReportPdf(
      user: user,
      aiScanDate: aiScanDate,
      symptomsCount: symptomsCount,
      riskLevel: riskLevel,
      detectedSymptoms: detectedSymptoms,
      opticalScanDate: opticalScanDate,
      opticalScanTarget: opticalScanTarget,
      opticalScanPallorGrade: opticalScanPallorGrade,
      opticalScanErythemaIndex: opticalScanErythemaIndex,
      opticalScanRednessRatio: opticalScanRednessRatio,
      opticalScanConfidence: opticalScanConfidence,
      opticalScanHbRange: opticalScanHbRange,
      opticalScanGeminiAnalysis: opticalScanGeminiAnalysis,
      latestBloodRecord: latestBloodRecord,
      allBloodRecords: allBloodRecords,
      activeMedicines: activeMedicines,
      format: format,
    );

    await Printing.sharePdf(
      bytes: pdfBytes,
      filename:
          'anemia_clinical_report_${DateFormat('yyyyMMdd').format(DateTime.now())}.pdf',
    );
  }

  Future<void> previewComprehensiveDoctorReport({
    required UserEntity user,
    DateTime? aiScanDate,
    int? symptomsCount,
    String? riskLevel,
    List<String>? detectedSymptoms,
    DateTime? opticalScanDate,
    String? opticalScanTarget,
    String? opticalScanPallorGrade,
    double? opticalScanErythemaIndex,
    double? opticalScanRednessRatio,
    double? opticalScanConfidence,
    String? opticalScanHbRange,
    String? opticalScanGeminiAnalysis,
    BloodRecordEntity? latestBloodRecord,
    List<BloodRecordEntity>? allBloodRecords,
    List<MedicineEntity>? activeMedicines,
    PdfPageFormat format = PdfPageFormat.a4,
  }) async {
    await Printing.layoutPdf(
      onLayout: (PdfPageFormat pageFormat) async => generateDoctorReportPdf(
        user: user,
        aiScanDate: aiScanDate,
        symptomsCount: symptomsCount,
        riskLevel: riskLevel,
        detectedSymptoms: detectedSymptoms,
        opticalScanDate: opticalScanDate,
        opticalScanTarget: opticalScanTarget,
        opticalScanPallorGrade: opticalScanPallorGrade,
        opticalScanErythemaIndex: opticalScanErythemaIndex,
        opticalScanRednessRatio: opticalScanRednessRatio,
        opticalScanConfidence: opticalScanConfidence,
        opticalScanHbRange: opticalScanHbRange,
        opticalScanGeminiAnalysis: opticalScanGeminiAnalysis,
        latestBloodRecord: latestBloodRecord,
        allBloodRecords: allBloodRecords,
        activeMedicines: activeMedicines,
        format: pageFormat,
      ),
      name: 'anemia_clinical_report.pdf',
      format: format,
    );
  }

  static Future<Uint8List> generateDoctorReportPdf({
    required UserEntity user,
    DateTime? aiScanDate,
    int? symptomsCount,
    String? riskLevel,
    List<String>? detectedSymptoms,
    DateTime? opticalScanDate,
    String? opticalScanTarget,
    String? opticalScanPallorGrade,
    double? opticalScanErythemaIndex,
    double? opticalScanRednessRatio,
    double? opticalScanConfidence,
    String? opticalScanHbRange,
    String? opticalScanGeminiAnalysis,
    BloodRecordEntity? latestBloodRecord,
    List<BloodRecordEntity>? allBloodRecords,
    List<MedicineEntity>? activeMedicines,
    PdfPageFormat format = PdfPageFormat.a4,
  }) async {
    final theme = _getReportTheme();
    final pdf = pw.Document(theme: theme);
    final now = DateTime.now();
    final dateFormat = DateFormat('yyyy-MM-dd HH:mm');

    // Run Diagnostic AI Engine classification
    const diagnosticEngine = AnemiaDiagnosticEngine();
    AnemiaDiagnosticResult? diagResult;
    if (latestBloodRecord != null && latestBloodRecord.hemoglobin > 0) {
      diagResult = diagnosticEngine.predictComprehensive(
        hemoglobin: latestBloodRecord.hemoglobin,
        rbc: latestBloodRecord.rbc > 0 ? latestBloodRecord.rbc : null,
        mcv: latestBloodRecord.mcv > 0 ? latestBloodRecord.mcv : null,
        ferritin: latestBloodRecord.ferritin > 0
            ? latestBloodRecord.ferritin
            : null,
        b12: latestBloodRecord.b12 > 0 ? latestBloodRecord.b12 : null,
        hct: latestBloodRecord.hct > 0 ? latestBloodRecord.hct : null,
        mch: latestBloodRecord.mch > 0 ? latestBloodRecord.mch : null,
        mchc: latestBloodRecord.mchc > 0 ? latestBloodRecord.mchc : null,
        rdw: latestBloodRecord.rdw > 0 ? latestBloodRecord.rdw : null,
        age: user.age,
        gender: user.gender,
      );
    } else if (symptomsCount != null && symptomsCount > 0) {
      diagResult = diagnosticEngine.predictFromSymptoms(
        selectedSymptomIndices: const [],
        age: user.age,
        gender: user.gender,
      );
    }

    pdf.addPage(
      pw.MultiPage(
        pageFormat: format,
        margin: const pw.EdgeInsets.symmetric(horizontal: 26, vertical: 22),
        build: (pw.Context context) {
          final patientName = user.name?.isNotEmpty == true
              ? user.name!
              : 'N/A';
          final patientGender = user.gender?.isNotEmpty == true
              ? user.gender!
              : 'N/A';

          // BMI calculation
          String? bmiInfo;
          if (user.weight != null && user.height != null && user.height! > 0) {
            final hM = user.height! / 100;
            final bmi = user.weight! / (hM * hM);
            final bmiCategory = bmi < 18.5
                ? 'Underweight'
                : (bmi < 25.0
                      ? 'Normal'
                      : (bmi < 30.0 ? 'Overweight' : 'Obese'));
            bmiInfo = '${bmi.toStringAsFixed(1)} ($bmiCategory)';
          }

          // Clinical Food Allergies mapping
          final allergiesList = user.foodAllergies.map((allergyKey) {
            final allergy = FoodAllergy.fromKey(allergyKey);
            if (allergy != null) {
              if (allergy == FoodAllergy.favism) {
                return 'CRITICAL: Favism / G6PD Deficiency (Strict hemolysis prevention)';
              } else if (allergy == FoodAllergy.gluten) {
                return 'Celiac / Gluten Intolerance (Iron malabsorption risk)';
              }
              return allergy.displayNameEn;
            }
            return allergyKey;
          }).toList();

          final reportId =
              'REP-${DateFormat('yyyyMMdd').format(now)}-${user.id.isNotEmpty ? (user.id.length > 6 ? user.id.substring(0, 6).toUpperCase() : user.id.toUpperCase()) : 'PATIENT'}';

          return [
            // Header: Title & Metadata
            pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Expanded(
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Text(
                        'Anemia Care - Comprehensive Medical Consultation Report',
                        style: pw.TextStyle(
                          fontSize: 15,
                          fontWeight: pw.FontWeight.bold,
                          color: PdfColors.red900,
                        ),
                      ),
                      pw.SizedBox(height: 2),
                      pw.Text(
                        'Automated Multimodal Clinical Health Summary for Physician Review',
                        style: const pw.TextStyle(
                          fontSize: 8.5,
                          color: PdfColors.grey700,
                        ),
                      ),
                    ],
                  ),
                ),
                pw.SizedBox(width: 8),
                pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.end,
                  children: [
                    pw.Text(
                      dateFormat.format(now),
                      style: const pw.TextStyle(
                        fontSize: 8.5,
                        color: PdfColors.grey600,
                      ),
                    ),
                    pw.Text(
                      reportId,
                      style: pw.TextStyle(
                        fontSize: 8,
                        fontWeight: pw.FontWeight.bold,
                        color: PdfColors.grey700,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            pw.SizedBox(height: 8),
            pw.Divider(color: PdfColors.red800, thickness: 1.2),
            pw.SizedBox(height: 8),

            // Patient Demographics & Anthropometrics Box
            pw.Container(
              padding: const pw.EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 8,
              ),
              decoration: pw.BoxDecoration(
                color: PdfColors.grey100,
                borderRadius: pw.BorderRadius.circular(6),
              ),
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Row(
                    mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                    children: [
                      pw.Expanded(
                        child: pw.Column(
                          crossAxisAlignment: pw.CrossAxisAlignment.start,
                          children: [
                            pw.Text(
                              'Patient: $patientName',
                              textDirection: _containsArabic(patientName)
                                  ? pw.TextDirection.rtl
                                  : pw.TextDirection.ltr,
                              style: pw.TextStyle(
                                fontSize: 10.5,
                                fontWeight: pw.FontWeight.bold,
                              ),
                            ),
                            if (user.email.isNotEmpty) ...[
                              pw.SizedBox(height: 1),
                              pw.Text(
                                'Email: ${user.email}',
                                style: const pw.TextStyle(
                                  fontSize: 8.5,
                                  color: PdfColors.grey700,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                      pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.end,
                        children: [
                          pw.Text(
                            'Age: ${user.age != null ? "${user.age} yrs" : "N/A"}  |  Gender: $patientGender',
                            textDirection: _containsArabic(patientGender)
                                ? pw.TextDirection.rtl
                                : pw.TextDirection.ltr,
                            style: const pw.TextStyle(fontSize: 9),
                          ),
                          pw.SizedBox(height: 1),
                          pw.Text(
                            'Weight: ${user.weight != null ? "${user.weight!.toStringAsFixed(1)} kg" : "N/A"}  |  Height: ${user.height != null ? "${user.height!.toStringAsFixed(0)} cm" : "N/A"}${bmiInfo != null ? "  |  BMI: $bmiInfo" : ""}',
                            style: const pw.TextStyle(
                              fontSize: 8.5,
                              color: PdfColors.grey700,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  if (allergiesList.isNotEmpty) ...[
                    pw.SizedBox(height: 6),
                    pw.Container(
                      padding: const pw.EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 3,
                      ),
                      decoration: pw.BoxDecoration(
                        color:
                            user.foodAllergies.contains('favism') ||
                                user.foodAllergies.contains('gluten')
                            ? PdfColors.red50
                            : PdfColors.amber50,
                        border: pw.Border.all(
                          color:
                              user.foodAllergies.contains('favism') ||
                                  user.foodAllergies.contains('gluten')
                              ? PdfColors.red400
                              : PdfColors.amber400,
                          width: 0.8,
                        ),
                        borderRadius: pw.BorderRadius.circular(4),
                      ),
                      child: pw.Row(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          pw.Text(
                            'Clinical Allergies / Alerts: ',
                            style: pw.TextStyle(
                              fontSize: 8,
                              fontWeight: pw.FontWeight.bold,
                              color: user.foodAllergies.contains('favism')
                                  ? PdfColors.red900
                                  : PdfColors.brown800,
                            ),
                          ),
                          pw.Expanded(
                            child: pw.Text(
                              allergiesList.join('  •  '),
                              textDirection:
                                  _containsArabic(allergiesList.join('  •  '))
                                  ? pw.TextDirection.rtl
                                  : pw.TextDirection.ltr,
                              style: pw.TextStyle(
                                fontSize: 8,
                                color: user.foodAllergies.contains('favism')
                                    ? PdfColors.red900
                                    : PdfColors.brown800,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),

            // Critical Alert Banner
            if (latestBloodRecord != null &&
                latestBloodRecord.hemoglobin > 0 &&
                latestBloodRecord.hemoglobin < 7.0) ...[
              pw.SizedBox(height: 8),
              pw.Container(
                padding: const pw.EdgeInsets.all(8),
                decoration: pw.BoxDecoration(
                  color: PdfColors.red50,
                  border: pw.Border.all(color: PdfColors.red800, width: 1.5),
                  borderRadius: pw.BorderRadius.circular(6),
                ),
                child: pw.Row(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                      'CRITICAL ALERT: ',
                      style: pw.TextStyle(
                        fontSize: 9,
                        fontWeight: pw.FontWeight.bold,
                        color: PdfColors.red900,
                      ),
                    ),
                    pw.Expanded(
                      child: pw.Text(
                        'Patient hemoglobin is critically low (${latestBloodRecord.hemoglobin} g/dL < 7.0). Immediate clinical evaluation / transfusion protocol recommended.',
                        style: const pw.TextStyle(
                          fontSize: 8.5,
                          color: PdfColors.red900,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
            pw.SizedBox(height: 10),

            // Section 1: Non-Invasive Optical AI Screening
            pw.Text(
              '1. Non-Invasive Optical AI Screening (Microvascular Pallor Analysis)',
              style: pw.TextStyle(
                fontSize: 11,
                fontWeight: pw.FontWeight.bold,
                color: PdfColors.blueGrey900,
              ),
            ),
            pw.SizedBox(height: 4),
            pw.Container(
              padding: const pw.EdgeInsets.all(8),
              decoration: pw.BoxDecoration(
                border: pw.Border.all(color: PdfColors.grey300),
                borderRadius: pw.BorderRadius.circular(6),
              ),
              child: opticalScanPallorGrade != null || opticalScanTarget != null
                  ? pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Row(
                          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                          children: [
                            pw.Text(
                              'Target Site: ${opticalScanTarget == 'eyeConjunctiva' ? 'Palpebral Conjunctiva (Inner Lower Eyelid)' : (opticalScanTarget == 'fingernailBed' ? 'Fingernail Bed (Subungual Microvasculature)' : (opticalScanTarget ?? 'N/A'))}',
                              style: pw.TextStyle(
                                fontSize: 9,
                                fontWeight: pw.FontWeight.bold,
                              ),
                            ),
                            pw.Text(
                              'Screened: ${opticalScanDate != null ? DateFormat('yyyy-MM-dd').format(opticalScanDate) : DateFormat('yyyy-MM-dd').format(now)}',
                              style: const pw.TextStyle(
                                fontSize: 8.5,
                                color: PdfColors.grey600,
                              ),
                            ),
                          ],
                        ),
                        pw.SizedBox(height: 4),
                        pw.Row(
                          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                          children: [
                            pw.Text(
                              'Pallor Severity Grade: ${(opticalScanPallorGrade ?? 'N/A').toUpperCase()}',
                              style: pw.TextStyle(
                                fontSize: 9,
                                fontWeight: pw.FontWeight.bold,
                                color: opticalScanPallorGrade == 'severePallor'
                                    ? PdfColors.red800
                                    : (opticalScanPallorGrade ==
                                                  'moderatePallor' ||
                                              opticalScanPallorGrade ==
                                                  'mildPallor'
                                          ? PdfColors.orange800
                                          : PdfColors.green800),
                              ),
                            ),
                            if (opticalScanHbRange != null &&
                                opticalScanHbRange.isNotEmpty)
                              pw.Text(
                                'Estimated Hb: $opticalScanHbRange',
                                style: pw.TextStyle(
                                  fontSize: 8.5,
                                  fontWeight: pw.FontWeight.bold,
                                  color: PdfColors.blueGrey800,
                                ),
                              ),
                          ],
                        ),
                        pw.SizedBox(height: 4),
                        pw.Text(
                          'Erythema Index (EI): ${opticalScanErythemaIndex?.toStringAsFixed(3) ?? "N/A"}  |  Redness Ratio: ${opticalScanRednessRatio != null ? "${(opticalScanRednessRatio * 100).toStringAsFixed(1)}%" : "N/A"}${opticalScanConfidence != null ? "  |  Confidence: ${(opticalScanConfidence * 100).toStringAsFixed(0)}%" : ""}',
                          style: const pw.TextStyle(
                            fontSize: 8,
                            color: PdfColors.grey700,
                          ),
                        ),
                        if (opticalScanGeminiAnalysis != null &&
                            opticalScanGeminiAnalysis.isNotEmpty) ...[
                          pw.SizedBox(height: 5),
                          pw.Container(
                            padding: const pw.EdgeInsets.all(5),
                            decoration: pw.BoxDecoration(
                              color: PdfColors.grey50,
                              borderRadius: pw.BorderRadius.circular(4),
                              border: pw.Border.all(
                                color: PdfColors.grey200,
                                width: 0.6,
                              ),
                            ),
                            child: pw.Column(
                              crossAxisAlignment: pw.CrossAxisAlignment.start,
                              children: [
                                pw.Text(
                                  'AI Clinical Visual Impression (Gemini Vision):',
                                  style: pw.TextStyle(
                                    fontSize: 8,
                                    fontWeight: pw.FontWeight.bold,
                                    color: PdfColors.blueGrey800,
                                  ),
                                ),
                                pw.SizedBox(height: 2),
                                pw.Text(
                                  opticalScanGeminiAnalysis,
                                  textDirection:
                                      _containsArabic(opticalScanGeminiAnalysis)
                                      ? pw.TextDirection.rtl
                                      : pw.TextDirection.ltr,
                                  style: const pw.TextStyle(
                                    fontSize: 8,
                                    color: PdfColors.grey800,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ],
                    )
                  : pw.Text(
                      'No non-invasive optical screening recorded. (Patient can perform camera-based lower eyelid conjunctiva or fingernail bed screening in the app).',
                      style: const pw.TextStyle(
                        fontSize: 8.5,
                        color: PdfColors.grey600,
                      ),
                    ),
            ),
            pw.SizedBox(height: 10),

            // Section 2: AI Clinical Symptoms Screening & Diagnostic Assessment
            pw.Text(
              '2. AI Clinical Symptoms Screening & Diagnostic Assessment',
              style: pw.TextStyle(
                fontSize: 11,
                fontWeight: pw.FontWeight.bold,
                color: PdfColors.blueGrey900,
              ),
            ),
            pw.SizedBox(height: 4),
            pw.Container(
              padding: const pw.EdgeInsets.all(8),
              decoration: pw.BoxDecoration(
                border: pw.Border.all(color: PdfColors.grey300),
                borderRadius: pw.BorderRadius.circular(6),
              ),
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Row(
                    mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                    children: [
                      pw.Text(
                        'Risk Severity Level: ${(riskLevel ?? "N/A").toUpperCase()}',
                        style: pw.TextStyle(
                          fontSize: 9,
                          fontWeight: pw.FontWeight.bold,
                          color: riskLevel == 'high'
                              ? PdfColors.red800
                              : riskLevel == 'moderate'
                              ? PdfColors.orange800
                              : PdfColors.green800,
                        ),
                      ),
                      if (aiScanDate != null)
                        pw.Text(
                          'Screened: ${DateFormat('yyyy-MM-dd').format(aiScanDate)}',
                          style: const pw.TextStyle(
                            fontSize: 8.5,
                            color: PdfColors.grey600,
                          ),
                        ),
                    ],
                  ),
                  pw.SizedBox(height: 3),
                  pw.Text(
                    'Identified Symptoms: ${symptomsCount ?? 0} of 6 clinical signs',
                    style: const pw.TextStyle(fontSize: 8.5),
                  ),
                  if (detectedSymptoms != null &&
                      detectedSymptoms.isNotEmpty) ...[
                    pw.SizedBox(height: 4),
                    ...detectedSymptoms.map(
                      (symptom) => pw.Padding(
                        padding: const pw.EdgeInsets.only(bottom: 1.5),
                        child: pw.Row(
                          crossAxisAlignment: pw.CrossAxisAlignment.start,
                          children: [
                            pw.Text(
                              '• ',
                              style: const pw.TextStyle(fontSize: 8),
                            ),
                            pw.Expanded(
                              child: pw.Text(
                                symptom,
                                textDirection: _containsArabic(symptom)
                                    ? pw.TextDirection.rtl
                                    : pw.TextDirection.ltr,
                                style: const pw.TextStyle(fontSize: 8),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                  if (diagResult != null) ...[
                    pw.SizedBox(height: 6),
                    pw.Container(
                      padding: const pw.EdgeInsets.all(6),
                      decoration: pw.BoxDecoration(
                        color: PdfColors.grey50,
                        borderRadius: pw.BorderRadius.circular(4),
                        border: pw.Border.all(
                          color: PdfColors.grey200,
                          width: 0.5,
                        ),
                      ),
                      child: pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          pw.Row(
                            mainAxisAlignment:
                                pw.MainAxisAlignment.spaceBetween,
                            children: [
                              pw.Text(
                                'AI Diagnostic Subtype: ${diagResult.conditionType.displayNameEn}',
                                style: pw.TextStyle(
                                  fontSize: 8.5,
                                  fontWeight: pw.FontWeight.bold,
                                  color: PdfColors.blueGrey900,
                                ),
                              ),
                              pw.Text(
                                'Confidence: ${(diagResult.confidence * 100).toStringAsFixed(0)}%',
                                style: const pw.TextStyle(
                                  fontSize: 8,
                                  color: PdfColors.blueGrey700,
                                ),
                              ),
                            ],
                          ),
                          pw.SizedBox(height: 2),
                          pw.Text(
                            diagResult.clinicalSummaryEn,
                            style: const pw.TextStyle(
                              fontSize: 8,
                              color: PdfColors.grey800,
                            ),
                          ),
                          if (diagResult.contributingFactors.isNotEmpty) ...[
                            pw.SizedBox(height: 2),
                            pw.Text(
                              'Contributing Factors: ${diagResult.contributingFactors.join("  |  ")}',
                              textDirection:
                                  _containsArabic(
                                    diagResult.contributingFactors.first,
                                  )
                                  ? pw.TextDirection.rtl
                                  : pw.TextDirection.ltr,
                              style: const pw.TextStyle(
                                fontSize: 7.5,
                                color: PdfColors.grey700,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
            pw.SizedBox(height: 10),

            // Section 3: Laboratory CBC Blood Test Values & Trends
            pw.Text(
              '3. Laboratory CBC Blood Test Values & Longitudinal Trends',
              style: pw.TextStyle(
                fontSize: 11,
                fontWeight: pw.FontWeight.bold,
                color: PdfColors.blueGrey900,
              ),
            ),
            pw.SizedBox(height: 4),
            if (latestBloodRecord != null) ...[
              pw.TableHelper.fromTextArray(
                context: context,
                border: pw.TableBorder.all(color: PdfColors.grey300),
                headerStyle: pw.TextStyle(
                  fontSize: 8,
                  fontWeight: pw.FontWeight.bold,
                ),
                headerDecoration: const pw.BoxDecoration(
                  color: PdfColors.grey200,
                ),
                cellStyle: const pw.TextStyle(fontSize: 8),
                cellAlignment: pw.Alignment.center,
                headerAlignment: pw.Alignment.center,
                tableWidth: pw.TableWidth.max,
                columnWidths: const {
                  0: pw.FlexColumnWidth(1.8),
                  1: pw.FlexColumnWidth(1.8),
                  2: pw.FlexColumnWidth(1.3),
                  3: pw.FlexColumnWidth(1.3),
                  4: pw.FlexColumnWidth(1.6),
                  5: pw.FlexColumnWidth(1.6),
                },
                cellPadding: const pw.EdgeInsets.symmetric(
                  horizontal: 3,
                  vertical: 3,
                ),
                cellBuilder: (index, data, rowNum) => _buildTableCell(
                  data: data,
                  fontSize: 8,
                ),
                data: <List<String>>[
                  <String>[
                    'Test Date',
                    'Hemoglobin (Hb)',
                    'RBC',
                    'MCV',
                    'Ferritin',
                    'Vitamin B12',
                  ],
                  [
                    DateFormat('yyyy-MM-dd').format(latestBloodRecord.date),
                    '${latestBloodRecord.hemoglobin} g/dL',
                    latestBloodRecord.rbc > 0
                        ? '${latestBloodRecord.rbc} M/uL'
                        : 'N/A',
                    latestBloodRecord.mcv > 0
                        ? '${latestBloodRecord.mcv} fL'
                        : 'N/A',
                    latestBloodRecord.ferritin > 0
                        ? '${latestBloodRecord.ferritin} ng/mL'
                        : 'N/A',
                    latestBloodRecord.b12 > 0
                        ? '${latestBloodRecord.b12} pg/mL'
                        : 'N/A',
                  ],
                ],
              ),
              if (latestBloodRecord.hct > 0 ||
                  latestBloodRecord.mch > 0 ||
                  latestBloodRecord.mchc > 0 ||
                  latestBloodRecord.rdw > 0) ...[
                pw.SizedBox(height: 4),
                pw.Container(
                  padding: const pw.EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 3,
                  ),
                  decoration: pw.BoxDecoration(
                    color: PdfColors.grey100,
                    borderRadius: pw.BorderRadius.circular(4),
                  ),
                  child: pw.Row(
                    mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                    children: [
                      pw.Text(
                        'RBC Indices:',
                        style: pw.TextStyle(
                          fontSize: 7.5,
                          fontWeight: pw.FontWeight.bold,
                        ),
                      ),
                      pw.Text(
                        [
                          if (latestBloodRecord.hct > 0)
                            'HCT: ${latestBloodRecord.hct}%',
                          if (latestBloodRecord.mch > 0)
                            'MCH: ${latestBloodRecord.mch} pg',
                          if (latestBloodRecord.mchc > 0)
                            'MCHC: ${latestBloodRecord.mchc} g/dL',
                          if (latestBloodRecord.rdw > 0)
                            'RDW: ${latestBloodRecord.rdw}%',
                        ].join('  |  '),
                        style: const pw.TextStyle(
                          fontSize: 7.5,
                          color: PdfColors.blueGrey800,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
              if (latestBloodRecord.mcv > 0 && latestBloodRecord.rbc > 0) ...[
                pw.SizedBox(height: 4),
                pw.Container(
                  padding: const pw.EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 3,
                  ),
                  decoration: pw.BoxDecoration(
                    color: PdfColors.grey100,
                    borderRadius: pw.BorderRadius.circular(4),
                  ),
                  child: pw.Row(
                    mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                    children: [
                      pw.Text(
                        'Clinical Indices:',
                        style: pw.TextStyle(
                          fontSize: 7.5,
                          fontWeight: pw.FontWeight.bold,
                        ),
                      ),
                      pw.Text(
                        'Mentzer Index (MCV/RBC): ${(latestBloodRecord.mcv / latestBloodRecord.rbc).toStringAsFixed(1)} '
                        '(${(latestBloodRecord.mcv / latestBloodRecord.rbc) < 13 ? "< 13.0, Thalassemia Trait suspicion" : ">= 13.0, Iron Deficiency pattern"})',
                        style: const pw.TextStyle(
                          fontSize: 7.5,
                          color: PdfColors.blueGrey800,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
              pw.SizedBox(height: 4),
              pw.Text(
                'Reference Ranges: Hb: M: 13.0-17.5, F: 12.0-15.5 g/dL  •  RBC: 4.2-5.9 M/uL  •  MCV: 80-100 fL  •  Ferritin: 15-300 ng/mL  •  B12: 200-900 pg/mL',
                style: const pw.TextStyle(
                  fontSize: 7,
                  color: PdfColors.grey600,
                ),
              ),
              if (latestBloodRecord.notes?.isNotEmpty == true) ...[
                pw.SizedBox(height: 3),
                pw.Text(
                  'Lab Notes: ${latestBloodRecord.notes}',
                  textDirection: _containsArabic(latestBloodRecord.notes!)
                      ? pw.TextDirection.rtl
                      : pw.TextDirection.ltr,
                  style: const pw.TextStyle(
                    fontSize: 7.5,
                    color: PdfColors.grey700,
                  ),
                ),
              ],

              // Longitudinal Blood Test History (if multiple records available)
              if (allBloodRecords != null && allBloodRecords.length > 1) ...[
                pw.SizedBox(height: 6),
                pw.Text(
                  'Longitudinal CBC Response to Therapy (Past Tests):',
                  style: pw.TextStyle(
                    fontSize: 8,
                    fontWeight: pw.FontWeight.bold,
                    color: PdfColors.blueGrey800,
                  ),
                ),
                pw.SizedBox(height: 2),
                pw.TableHelper.fromTextArray(
                  context: context,
                  border: pw.TableBorder.all(color: PdfColors.grey300),
                  headerStyle: pw.TextStyle(
                    fontSize: 7,
                    fontWeight: pw.FontWeight.bold,
                  ),
                  headerDecoration: const pw.BoxDecoration(
                    color: PdfColors.grey100,
                  ),
                  cellStyle: const pw.TextStyle(fontSize: 7),
                  cellAlignment: pw.Alignment.center,
                  headerAlignment: pw.Alignment.center,
                  tableWidth: pw.TableWidth.max,
                  columnWidths: const {
                    0: pw.FlexColumnWidth(1.8),
                    1: pw.FlexColumnWidth(1.4),
                    2: pw.FlexColumnWidth(1.4),
                    3: pw.FlexColumnWidth(1.2),
                    4: pw.FlexColumnWidth(1.2),
                    5: pw.FlexColumnWidth(2.0),
                  },
                  cellPadding: const pw.EdgeInsets.symmetric(
                    horizontal: 2,
                    vertical: 2,
                  ),
                  cellBuilder: (index, data, rowNum) => _buildTableCell(
                    data: data,
                    fontSize: 7,
                  ),
                  data: <List<String>>[
                    <String>[
                      'Date',
                      'Hb (g/dL)',
                      'Ferritin (ng/mL)',
                      'MCV (fL)',
                      'RBC (M/uL)',
                      'Notes',
                    ],
                    ...allBloodRecords
                        .take(4)
                        .map(
                          (r) => [
                            DateFormat('yyyy-MM-dd').format(r.date),
                            r.hemoglobin > 0
                                ? r.hemoglobin.toStringAsFixed(1)
                                : '-',
                            r.ferritin > 0
                                ? r.ferritin.toStringAsFixed(0)
                                : '-',
                            r.mcv > 0 ? r.mcv.toStringAsFixed(1) : '-',
                            r.rbc > 0 ? r.rbc.toStringAsFixed(1) : '-',
                            r.notes?.isNotEmpty == true ? r.notes! : '-',
                          ],
                        ),
                  ],
                ),
              ],
            ] else ...[
              pw.Container(
                padding: const pw.EdgeInsets.all(8),
                decoration: pw.BoxDecoration(
                  color: PdfColors.grey100,
                  borderRadius: pw.BorderRadius.circular(6),
                ),
                child: pw.Text(
                  'No laboratory CBC blood test attached yet. Patient is advised to complete a CBC test for lab verification.',
                  style: const pw.TextStyle(
                    fontSize: 8.5,
                    color: PdfColors.grey700,
                  ),
                ),
              ),
            ],
            pw.SizedBox(height: 10),

            // Section 4: Medication Regimen & Supplementation
            pw.Text(
              '4. Medication Regimen & Supplementation',
              style: pw.TextStyle(
                fontSize: 11,
                fontWeight: pw.FontWeight.bold,
                color: PdfColors.blueGrey900,
              ),
            ),
            pw.SizedBox(height: 4),
            if (activeMedicines != null && activeMedicines.isNotEmpty) ...[
              pw.TableHelper.fromTextArray(
                context: context,
                border: pw.TableBorder.all(color: PdfColors.grey300),
                headerStyle: pw.TextStyle(
                  fontSize: 7.5,
                  fontWeight: pw.FontWeight.bold,
                ),
                headerDecoration: const pw.BoxDecoration(
                  color: PdfColors.grey200,
                ),
                cellStyle: const pw.TextStyle(fontSize: 7.5),
                cellAlignment: pw.Alignment.center,
                headerAlignment: pw.Alignment.center,
                tableWidth: pw.TableWidth.max,
                columnWidths: const {
                  0: pw.FlexColumnWidth(2.8),
                  1: pw.FlexColumnWidth(2.0),
                  2: pw.FlexColumnWidth(2.2),
                  3: pw.FlexColumnWidth(1.5),
                  4: pw.FlexColumnWidth(1.5),
                },
                cellPadding: const pw.EdgeInsets.symmetric(
                  horizontal: 4,
                  vertical: 3.5,
                ),
                cellBuilder: (index, data, rowNum) => _buildTableCell(
                  data: data,
                  fontSize: 7.5,
                ),
                data: <List<String>>[
                  <String>[
                    'Medication',
                    'Dose',
                    'Schedule & Frequency',
                    'Adherence Streak',
                    'Status',
                  ],
                  ...activeMedicines.map((m) {
                    final freq = m.daysList.length == 7
                        ? 'Daily at ${m.time}'
                        : (m.daysList.isEmpty
                              ? 'At ${m.time}'
                              : '${m.daysList.map((d) => ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'][d - 1]).join(",")} at ${m.time}');
                    return [
                      m.name,
                      m.dose,
                      freq,
                      '${m.streakDays} days',
                      m.isTakenToday ? 'Taken Today' : 'Scheduled',
                    ];
                  }),
                ],
              ),
            ] else ...[
              pw.Container(
                padding: const pw.EdgeInsets.all(8),
                decoration: pw.BoxDecoration(
                  color: PdfColors.grey100,
                  borderRadius: pw.BorderRadius.circular(6),
                ),
                child: pw.Text(
                  'No medications currently registered.',
                  style: const pw.TextStyle(
                    fontSize: 8.5,
                    color: PdfColors.grey700,
                  ),
                ),
              ),
            ],
            pw.SizedBox(height: 12),

            // Section 5: Physician Clinical Notes & Consultation Section
            pw.Container(
              padding: const pw.EdgeInsets.all(8),
              decoration: pw.BoxDecoration(
                border: pw.Border.all(color: PdfColors.grey400, width: 0.8),
                borderRadius: pw.BorderRadius.circular(6),
              ),
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text(
                    'Physician Clinical Consultation Notes & Recommended Therapy:',
                    style: pw.TextStyle(
                      fontSize: 8.5,
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),
                  pw.SizedBox(height: 28),
                  pw.Divider(color: PdfColors.grey300, thickness: 0.5),
                  pw.SizedBox(height: 6),
                  pw.Row(
                    mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                    children: [
                      pw.Expanded(
                        child: pw.Text(
                          'Physician Name / Stamp: _______________________',
                          style: const pw.TextStyle(fontSize: 8),
                        ),
                      ),
                      pw.SizedBox(width: 8),
                      pw.Expanded(
                        child: pw.Text(
                          'Signature: _______________________',
                          textAlign: pw.TextAlign.right,
                          style: const pw.TextStyle(fontSize: 8),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            pw.SizedBox(height: 8),

            // Footer Disclaimer
            pw.Text(
              'Notice: This confidential medical consultation report was generated by Anemia Smart Coach as assistive clinical decision support. It is not an automated medical diagnosis and must be evaluated by a licensed physician.',
              style: const pw.TextStyle(
                fontSize: 6.5,
                color: PdfColors.grey600,
              ),
            ),
          ];
        },
      ),
    );

    return pdf.save();
  }
}

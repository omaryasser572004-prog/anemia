import 'package:anemia_core/anemia_core.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';

class CbcExtractionResult {
  final Map<String, double> metrics;
  final DateTime? reportDate;

  const CbcExtractionResult({required this.metrics, this.reportDate});
}

class MLKitService {
  static MLKitService? _instance;
  final AnemiaLogger _logger = const AnemiaLogger('MLKitService');

  static MLKitService get instance {
    _instance ??= MLKitService._internal();
    return _instance!;
  }

  factory MLKitService() => instance;

  MLKitService._internal();

  Future<Map<String, double>> extractBloodMetricsFromImage(String imagePath) =>
      extractBloodValuesFromImage(imagePath);

  Future<Map<String, double>> extractBloodValuesFromImage(
    String imagePath,
  ) async {
    final report = await extractFullReportFromImage(imagePath);
    return report.metrics;
  }

  Future<CbcExtractionResult> extractFullReportFromImage(
    String imagePath,
  ) async {
    try {
      final inputImage = InputImage.fromFilePath(imagePath);
      final textRecognizer = TextRecognizer();
      final recognizedText = await textRecognizer.processImage(inputImage);
      await textRecognizer.close();

      // First try extracting by reconstructing table rows via Y-coordinates
      final rowText = _reconstructTableRows(recognizedText);
      final results = _parseBloodValues(rowText);

      // Supplement any missing metrics with raw recognizedText lines
      final rawResults = _parseBloodValues(recognizedText.text);
      for (final entry in rawResults.entries) {
        results.putIfAbsent(entry.key, () => entry.value);
      }

      final reportDate =
          extractReportDate(rowText) ?? extractReportDate(recognizedText.text);

      return CbcExtractionResult(metrics: results, reportDate: reportDate);
    } catch (e, stackTrace) {
      _logger.error('Failed to extract text from image', e, stackTrace);
      throw AnemiaException.fromError(
        e,
        unknownErrorMessage: 'فشل في قراءة الصورة واستخراج النصوص',
      );
    }
  }

  Future<CbcExtractionResult> extractFullReportFromText(String text) async {
    return CbcExtractionResult(
      metrics: _parseBloodValues(text),
      reportDate: extractReportDate(text),
    );
  }

  Future<Map<String, double>> extractBloodValuesFromText(String text) async {
    return _parseBloodValues(text);
  }

  String _reconstructTableRows(RecognizedText recognizedText) {
    final allLines = <TextLine>[];
    for (final block in recognizedText.blocks) {
      allLines.addAll(block.lines);
    }

    if (allLines.isEmpty) return recognizedText.text;

    // Sort lines by vertical position (top)
    allLines.sort((a, b) => a.boundingBox.top.compareTo(b.boundingBox.top));

    // Group lines that are approximately on the same horizontal row
    final rows = <List<TextLine>>[];
    for (final line in allLines) {
      bool added = false;
      for (final row in rows) {
        final rowTop = row.first.boundingBox.top;
        final rowHeight = row.first.boundingBox.height;
        final lineTop = line.boundingBox.top;
        final lineHeight = line.boundingBox.height;
        final tolerance =
            (rowHeight > lineHeight ? rowHeight : lineHeight) * 0.7;

        if ((lineTop - rowTop).abs() <= tolerance) {
          row.add(line);
          added = true;
          break;
        }
      }
      if (!added) {
        rows.add([line]);
      }
    }

    // Sort each row by horizontal position (left) and join with space
    final reconstructedLines = <String>[];
    for (final row in rows) {
      row.sort((a, b) => a.boundingBox.left.compareTo(b.boundingBox.left));
      reconstructedLines.add(row.map((l) => l.text).join(' '));
    }

    return reconstructedLines.join('\n');
  }

  Map<String, double> _parseBloodValues(String text) {
    final bloodValues = <String, double>{};
    final lines = text.split('\n');

    final patterns = {
      'hemoglobin': [
        'hemoglobin',
        'haemoglobin',
        'hb',
        'hgb',
        'hgb.',
        'هيموجلوبين',
        'هيموغلوبين',
        'خضاب الدم',
        'الهيموجلوبين',
        'الهيموغلوبين',
      ],
      'rbc': [
        'red cell count',
        'red blood cell count',
        'red blood cell',
        'red blood cells',
        'red cell',
        'red cells',
        'rbc count',
        'total rbc',
        'rbcs',
        'rbc',
        'r.b.c.',
        'r.b.c',
        'erythrocyte',
        'erythrocytes',
        'كريات الدم الحمراء',
        'كريات حمراء',
        'خلايا الدم الحمراء',
        'كرات الدم الحمراء',
        'الكريات الحمراء',
        'عدد الكريات الحمراء',
      ],
      'mcv': [
        'mean corpuscular volume',
        'mean cell volume',
        'mcv',
        'm.c.v.',
        'm.c.v',
        'متوسط حجم الكرية',
        'متوسط حجم الكريات',
        'حجم الكريات',
        'حجم الكرية',
      ],
      'ferritin': [
        'serum ferritin',
        's. ferritin',
        's.ferritin',
        'ferritin',
        'فيريتين',
        'مخزون الحديد',
        'فيرتين',
        'سيروم فيريتين',
      ],
      'b12': [
        'vitamin b12',
        'vitamin b-12',
        'vit b12',
        'vit. b12',
        'vit b-12',
        'b12',
        'فيتامين ب12',
        'فيتامين ب 12',
        'فيتامين b12',
        'فيتامين b-12',
      ],
      'hct': [
        'haematocrit',
        'haemtocrit',
        'hematocrit',
        'hct',
        'pcv',
        'packed cell volume',
        'حجم الخلايا المكدسة',
        'الهيماتوكريت',
      ],
      'rdw': [
        'rdw-cv',
        'rdw-sd',
        'rdw cv',
        'rdw sd',
        'rdw',
        'red cell distribution width',
        'عرض توزيع كريات الدم',
      ],
      'mchc': [
        'mean corpuscular hemoglobin concentration',
        'mchc',
        'm.c.h.c.',
        'm.c.h.c',
        'تركيز هيموجلوبين الكريات',
      ],
      'mch': [
        'mean corpuscular hemoglobin',
        'mean cell hemoglobin',
        'mch',
        'm.c.h.',
        'm.c.h',
        'متوسط هيموجلوبين الكرية',
      ],
      'platelets': [
        'platelets',
        'platelet count',
        'platelet',
        'plt',
        'plt.',
        'صفائح دموية',
        'الصفائح الدموية',
        'عدد الصفائح الدموية',
        'عدد الصفائح',
      ],
      'wbc': [
        'white cell count',
        'white blood cell count',
        'white blood cells',
        'white blood cell',
        'white cells',
        'white cell',
        'wbc count',
        'wbc',
        'w.b.c.',
        'w.b.c',
        'leukocytes',
        'leukocyte',
        'leucocytes',
        'كرات الدم البيضاء',
        'خلايا الدم البيضاء',
        'كريات الدم البيضاء',
        'الكريات البيضاء',
        'عدد الكريات البيضاء',
      ],
      'neutrophils': [
        'neutrophils%',
        'neutrophils',
        'neutrophil',
        'neut',
        'neut.',
        'الخلايا المتعادلة',
        'خلايا متعادلة',
        'المتعادلة',
        'عدلات',
      ],
      'lymphocytes': [
        'lymphocytes%',
        'lymphocytes',
        'lymphocyte',
        'lymph',
        'lymph.',
        'الخلايا اللمفاوية',
        'خلايا لمفاوية',
        'اللمفاوية',
        'لمفاويات',
      ],
      'monocytes': [
        'monocytes%',
        'monocytes',
        'monocyte',
        'mono',
        'mono.',
        'وحيدات النواة',
        'الخلايا وحيدة النواة',
        'وحيدات',
      ],
      'eosinophils': [
        'eosinophils%',
        'eosinophil%',
        'eosinophils',
        'eosinophil',
        'eosin',
        'eos',
        'eos.',
        'الخلايا الحامضية',
        'الحامضية',
        'حمضيات',
      ],
      'basophils': [
        'basophils%',
        'basophil%',
        'basophils',
        'basophil',
        'baso',
        'baso.',
        'الخلايا القاعدية',
        'القاعدية',
        'قاعديات',
      ],
    };

    for (int i = 0; i < lines.length; i++) {
      final line = lines[i];
      final lowerLine = line.toLowerCase();

      for (final entry in patterns.entries) {
        if (bloodValues.containsKey(entry.key)) continue;

        bool found = false;
        int patternIndex = -1;
        int patternLen = 0;
        for (final pattern in entry.value) {
          final idx = lowerLine.indexOf(pattern.toLowerCase());
          if (idx != -1) {
            // Guard: do not let 'mch' match as substring of 'mchc'
            if (pattern == 'mch' && idx + pattern.length < lowerLine.length) {
              final nextChar = lowerLine[idx + pattern.length];
              if (nextChar == 'c') continue;
            }
            found = true;
            patternIndex = idx;
            patternLen = pattern.length;
            break;
          }
        }

        if (found) {
          // Look for number after the pattern first (e.g. "Hemoglobin: 13.5")
          final textAfter = line.substring(patternIndex + patternLen);
          double? value = _extractNumber(textAfter, metricKey: entry.key);

          // Fallback to searching the whole line if not found after pattern
          value ??= _extractNumber(line, metricKey: entry.key);

          // Fallback to searching the next line if this line had only the label
          if (value == null && i + 1 < lines.length) {
            value = _extractNumber(lines[i + 1], metricKey: entry.key);
          }

          if (value != null) {
            if (entry.key == 'hemoglobin' && value > 25) {
              bloodValues[entry.key] = value / 10;
            } else {
              bloodValues[entry.key] = value;
            }
          }
        }
      }
    }

    return bloodValues;
  }

  double? _extractNumber(String text, {String? metricKey}) {
    String normalizedText = text;

    // Convert Arabic-Indic numerals
    final arabicDigits = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];
    for (int i = 0; i < 10; i++) {
      normalizedText = normalizedText.replaceAll(arabicDigits[i], i.toString());
    }

    // Replace comma or Arabic comma between digits (e.g. 13,5 or 13،5 -> 13.5)
    normalizedText = normalizedText.replaceAllMapped(
      RegExp(r'(\d+)[,،](\d+)'),
      (m) => '${m[1]}.${m[2]}',
    );

    // If text starts with list numbering like "1. " or "2) ", strip it
    normalizedText = normalizedText.replaceFirst(
      RegExp(r'^\s*\d+[\.\-\)]\s+'),
      '',
    );

    // Strip scientific exponent units like x10^6, 10^6, 10^3, x10*3, etc.
    // Must be preceded by x/* or contain ^ to avoid stripping ordinary numbers like 100
    normalizedText = normalizedText.replaceAll(
      RegExp(
        r'(?:[xX*]\s*10\s*(?:\^|\*)?\s*[0-9]+|10\s*\^\s*[0-9]+)',
        caseSensitive: false,
      ),
      '',
    );

    // Strip common medical compound unit abbreviations first
    normalizedText = normalizedText.replaceAll(
      RegExp(
        r'\b(gm/dl|g/dl|fl|pg|ng/ml|pg/ml|mg/dl|%)\b',
        caseSensitive: false,
      ),
      '',
    );

    // Strip trailing slash units
    normalizedText = normalizedText.replaceAll(
      RegExp(r'/(cmm|cumm|ul|μl|ml|l|dl)', caseSensitive: false),
      '',
    );

    // Strip reference range expressions so they don't get captured as patient result
    // 1. Parenthesized or bracketed ranges: (12.0 - 16.0), [80-100], (12.0 to 16.0)
    normalizedText = normalizedText.replaceAll(
      RegExp(
        r'[\(\[]\s*\d+(?:\.\d+)?\s*(?:[\-–—~]|to)\s*\d+(?:\.\d+)?\s*[\)\]]',
        caseSensitive: false,
      ),
      ' ',
    );

    // 2. Reference keywords prefix: "Ref: 12.0 - 16.0" or "Normal 12-16"
    normalizedText = normalizedText.replaceAll(
      RegExp(
        r'(?:ref(?:erence)?|normal|range|interval|المعدل الطبيعي|المعدل)[\s:]*[\(\[]?\s*\d+(?:\.\d+)?(?:\s*(?:[\-–—~]|to)\s*\d+(?:\.\d+)?)?[\)\]]?',
        caseSensitive: false,
      ),
      ' ',
    );

    // 3. Hyphenated/dash ranges: "12.0 - 16.0" or "3.5 - 5.5" or "12.0-16.0"
    normalizedText = normalizedText.replaceAll(
      RegExp(
        r'\b\d+(?:\.\d+)?\s*(?:[\-–—~]|to)\s*\d+(?:\.\d+)?\b',
        caseSensitive: false,
      ),
      ' ',
    );

    // 4. Dot ranges: "12.0 ... 16.0"
    normalizedText = normalizedText.replaceAll(
      RegExp(r'\b\d+(?:\.\d+)?\s*\.{2,3}\s*\d+(?:\.\d+)?\b'),
      ' ',
    );

    // Strip flags and status labels (e.g. * or L or H or Low)
    normalizedText = normalizedText.replaceAll(
      RegExp(
        r'[*▼▲!]|(\b(low|high|normal|l|h|abnormal|flag)\b)',
        caseSensitive: false,
      ),
      ' ',
    );

    final regex = RegExp(r'(\d+\.?\d*)');
    final matches = regex.allMatches(normalizedText);

    if (matches.isEmpty) return null;

    final candidates = <double>[];
    for (final match in matches) {
      final parsed = double.tryParse(match.group(1)!);
      if (parsed != null) {
        candidates.add(parsed);
      }
    }

    if (candidates.isEmpty) return null;

    // If a metricKey is provided, filter or prioritize clinically plausible candidates
    if (metricKey != null) {
      for (final val in candidates) {
        if (_isClinicallyPlausible(metricKey, val)) {
          return val;
        }
      }
    }

    return candidates.first;
  }

  bool _isClinicallyPlausible(String metricKey, double value) {
    switch (metricKey) {
      case 'hemoglobin':
        return (value >= 3.0 && value <= 25.0) ||
            (value > 25.0 && value <= 250.0);
      case 'rbc':
        return value >= 1.0 && value <= 8.5;
      case 'mcv':
        return value >= 40.0 && value <= 140.0;
      case 'ferritin':
        return value >= 1.0 && value <= 2000.0;
      case 'b12':
        return value >= 30.0 && value <= 2500.0;
      case 'hct':
        return value >= 10.0 && value <= 70.0;
      case 'rdw':
        return value >= 8.0 && value <= 35.0;
      case 'mch':
        return value >= 15.0 && value <= 50.0;
      case 'mchc':
        return value >= 25.0 && value <= 45.0;
      case 'platelets':
        return value >= 20.0 && value <= 1500.0;
      case 'wbc':
        return value >= 0.5 && value <= 100.0;
      case 'neutrophils':
      case 'lymphocytes':
      case 'monocytes':
      case 'eosinophils':
      case 'basophils':
        return value >= 0.0 && value <= 100.0;
      default:
        return true;
    }
  }

  /// Extracts report date from recognized OCR text.
  ///
  /// Supports:
  /// - YYYY/M/D, YYYY-M-D, YYYY.M.D (e.g. ٢٠٢٦/٩/٣ or 2026/9/3 or 2026-09-03)
  /// - D/M/YYYY, DD-MM-YYYY (e.g. 3/9/2026 or 03-09-2026)
  DateTime? extractReportDate(String text) {
    String normalizedText = text;
    final arabicDigits = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];
    for (int i = 0; i < 10; i++) {
      normalizedText = normalizedText.replaceAll(arabicDigits[i], i.toString());
    }

    final lines = normalizedText.split('\n');

    // Priority 1: Check lines containing date keywords (e.g. "التاريخ : 2026/9/3" or "Date: 3/9/2026")
    final dateKeywords = [
      'تاريخ',
      'التاريخ',
      'date',
      'dated',
      'collected',
      'received',
      'reported',
    ];
    for (int i = 0; i < lines.length; i++) {
      final line = lines[i];
      final lower = line.toLowerCase();
      if (dateKeywords.any((k) => lower.contains(k))) {
        final parsed = _parseDateFromLine(line);
        if (parsed != null) return parsed;
        // Also check next line in case date is on the line below the label
        if (i + 1 < lines.length) {
          final nextParsed = _parseDateFromLine(lines[i + 1]);
          if (nextParsed != null) return nextParsed;
        }
      }
    }

    // Priority 2: Check all lines in the document
    for (final line in lines) {
      final parsed = _parseDateFromLine(line);
      if (parsed != null) return parsed;
    }

    // Priority 3: Check across the full text
    final fullParsed = _parseDateFromLine(normalizedText);
    if (fullParsed != null) return fullParsed;

    return null;
  }

  DateTime? _parseDateFromLine(String line) {
    // 1. Format: YYYY/M/D or YYYY-M-D or YYYY.M.D (e.g. 2026/9/3 or 2026 / 9 / 3 or 2026-09-03)
    // Allows optional whitespace around delimiters
    final ymdRegex = RegExp(
      r'(?:^|[^\d])(20\d{2})\s*[\/\-\.]\s*(0?[1-9]|1[0-2])\s*[\/\-\.]\s*(0?[1-9]|[12]\d|3[01])(?!\d)',
    );
    final ymdMatch = ymdRegex.firstMatch(line);
    if (ymdMatch != null) {
      final year = int.tryParse(ymdMatch.group(1)!);
      final month = int.tryParse(ymdMatch.group(2)!);
      final day = int.tryParse(ymdMatch.group(3)!);
      if (year != null && month != null && day != null) {
        return _validateDate(year, month, day);
      }
    }

    // 2. Format: D/M/YYYY or DD-MM-YYYY (e.g. 3/9/2026 or 3 / 9 / 2026 or 03-09-2026)
    final dmyRegex = RegExp(
      r'(?:^|[^\d])(0?[1-9]|[12]\d|3[01])\s*[\/\-\.]\s*(0?[1-9]|1[0-2])\s*[\/\-\.]\s*(20\d{2})(?!\d)',
    );
    final dmyMatch = dmyRegex.firstMatch(line);
    if (dmyMatch != null) {
      final day = int.tryParse(dmyMatch.group(1)!);
      final month = int.tryParse(dmyMatch.group(2)!);
      final year = int.tryParse(dmyMatch.group(3)!);
      if (year != null && month != null && day != null) {
        return _validateDate(year, month, day);
      }
    }

    return null;
  }

  DateTime? _validateDate(int year, int month, int day) {
    if (year < 2000 || year > 2035) return null;
    if (month < 1 || month > 12) return null;
    if (day < 1 || day > 31) return null;
    try {
      final dt = DateTime(year, month, day);
      if (dt.year == year && dt.month == month && dt.day == day) {
        return dt;
      }
    } catch (_) {}
    return null;
  }
}

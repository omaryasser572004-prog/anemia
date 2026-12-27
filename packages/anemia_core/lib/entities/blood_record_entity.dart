part of '../anemia_core.dart';

class BloodRecordEntity extends Equatable {
  final String id;
  final String userId;
  final DateTime date;
  final double hemoglobin;
  final double rbc;
  final double mcv;
  final double ferritin;
  final double b12;
  final double hct;
  final double mch;
  final double mchc;
  final double rdw;
  final double platelets;
  final double wbc;
  final double neutrophils;
  final double lymphocytes;
  final double monocytes;
  final double eosinophils;
  final double basophils;
  final String? notes;

  const BloodRecordEntity({
    required this.id,
    required this.userId,
    required this.date,
    required this.hemoglobin,
    required this.rbc,
    required this.mcv,
    required this.ferritin,
    required this.b12,
    this.hct = 0.0,
    this.mch = 0.0,
    this.mchc = 0.0,
    this.rdw = 0.0,
    this.platelets = 0.0,
    this.wbc = 0.0,
    this.neutrophils = 0.0,
    this.lymphocytes = 0.0,
    this.monocytes = 0.0,
    this.eosinophils = 0.0,
    this.basophils = 0.0,
    this.notes,
  });

  static final placeHolder = BloodRecordEntity(
    id: 'blood_record_placeholder',
    userId: 'user_placeholder',
    date: DateTime.now(),
    hemoglobin: 12.5,
    rbc: 4.5,
    mcv: 85.0,
    ferritin: 50.0,
    b12: 300.0,
    hct: 40.0,
    mch: 29.5,
    mchc: 33.5,
    rdw: 13.0,
    platelets: 220.0,
    wbc: 6.5,
    neutrophils: 55.0,
    lymphocytes: 35.0,
    monocytes: 5.0,
    eosinophils: 3.0,
    basophils: 0.5,
    notes: 'تحليل دم روتيني',
  );

  BloodRecordEntity copyWith({
    String? id,
    String? userId,
    DateTime? date,
    double? hemoglobin,
    double? rbc,
    double? mcv,
    double? ferritin,
    double? b12,
    double? hct,
    double? mch,
    double? mchc,
    double? rdw,
    double? platelets,
    double? wbc,
    double? neutrophils,
    double? lymphocytes,
    double? monocytes,
    double? eosinophils,
    double? basophils,
    AnemiaNullableValue<String?>? notes,
  }) {
    return BloodRecordEntity(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      date: date ?? this.date,
      hemoglobin: hemoglobin ?? this.hemoglobin,
      rbc: rbc ?? this.rbc,
      mcv: mcv ?? this.mcv,
      ferritin: ferritin ?? this.ferritin,
      b12: b12 ?? this.b12,
      hct: hct ?? this.hct,
      mch: mch ?? this.mch,
      mchc: mchc ?? this.mchc,
      rdw: rdw ?? this.rdw,
      platelets: platelets ?? this.platelets,
      wbc: wbc ?? this.wbc,
      neutrophils: neutrophils ?? this.neutrophils,
      lymphocytes: lymphocytes ?? this.lymphocytes,
      monocytes: monocytes ?? this.monocytes,
      eosinophils: eosinophils ?? this.eosinophils,
      basophils: basophils ?? this.basophils,
      notes: notes != null ? notes.value : this.notes,
    );
  }

  @override
  List<Object?> get props => [
    id,
    userId,
    date,
    hemoglobin,
    rbc,
    mcv,
    ferritin,
    b12,
    hct,
    mch,
    mchc,
    rdw,
    platelets,
    wbc,
    neutrophils,
    lymphocytes,
    monocytes,
    eosinophils,
    basophils,
    notes,
  ];
}

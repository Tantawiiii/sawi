class UnitMeasureModel {
  final int id;
  final String nameEn;
  final String nameAr;

  const UnitMeasureModel({
    required this.id,
    required this.nameEn,
    required this.nameAr,
  });

  factory UnitMeasureModel.fromJson(Map<String, dynamic> json) {
    return UnitMeasureModel(
      id: (json['id'] as num?)?.toInt() ?? 0,
      nameEn: json['name_en'] as String? ?? json['name'] as String? ?? '',
      nameAr: json['name_ar'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name_en': nameEn,
      'name_ar': nameAr,
    };
  }

  UnitMeasureModel copyWith({
    int? id,
    String? nameEn,
    String? nameAr,
  }) {
    return UnitMeasureModel(
      id: id ?? this.id,
      nameEn: nameEn ?? this.nameEn,
      nameAr: nameAr ?? this.nameAr,
    );
  }
}


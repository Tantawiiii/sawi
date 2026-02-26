class ProductTypeModel {
  final int id;
  final int companyId;
  final String name;
  final bool isActive;

  const ProductTypeModel({
    required this.id,
    required this.companyId,
    required this.name,
    required this.isActive,
  });

  factory ProductTypeModel.fromJson(Map<String, dynamic> json) {
    return ProductTypeModel(
      id: (json['id'] as num?)?.toInt() ?? 0,
      companyId: (json['company_id'] as num?)?.toInt() ?? 0,
      name: json['name'] as String? ?? '',
      isActive: json['is_active'] == 1 || json['is_active'] == true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'company_id': companyId,
      'name': name,
      'is_active': isActive ? 1 : 0,
    };
  }

  ProductTypeModel copyWith({
    int? id,
    int? companyId,
    String? name,
    bool? isActive,
  }) {
    return ProductTypeModel(
      id: id ?? this.id,
      companyId: companyId ?? this.companyId,
      name: name ?? this.name,
      isActive: isActive ?? this.isActive,
    );
  }
}


class TaxSetting {
  final int id;
  final String name;
  final double percentage;
  final bool isActive;

  const TaxSetting({
    required this.id,
    required this.name,
    required this.percentage,
    required this.isActive,
  });

  factory TaxSetting.fromJson(Map<String, dynamic> json) {
    return TaxSetting(
      id: json['id'] as int,
      name: json['name'] as String? ?? '',
      percentage: (json['percentage'] is int)
          ? (json['percentage'] as int).toDouble()
          : (json['percentage'] as num?)?.toDouble() ?? 0,
      isActive: (json['is_active'] as int? ?? 1) == 1,
    );
  }
}

class TaxSettingsPagination {
  final int currentPage;
  final int from;
  final int to;
  final int total;
  final int perPage;
  final int lastPage;

  const TaxSettingsPagination({
    required this.currentPage,
    required this.from,
    required this.to,
    required this.total,
    required this.perPage,
    required this.lastPage,
  });

  factory TaxSettingsPagination.fromJson(Map<String, dynamic> json) {
    return TaxSettingsPagination(
      currentPage: json['current_page'] as int? ?? 1,
      from: json['from'] as int? ?? 0,
      to: json['to'] as int? ?? 0,
      total: json['total'] as int? ?? 0,
      perPage: json['per_page'] as int? ?? 0,
      lastPage: json['last_page'] as int? ?? 1,
    );
  }
}



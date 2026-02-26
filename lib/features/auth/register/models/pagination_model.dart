class PaginationModel {
  final int? currentPage;
  final int? from;
  final int? to;
  final int? total;
  final int? perPage;
  final int? lastPage;

  PaginationModel({
    this.currentPage,
    this.from,
    this.to,
    this.total,
    this.perPage,
    this.lastPage,
  });

  factory PaginationModel.fromJson(Map<String, dynamic> json) {
    return PaginationModel(
      currentPage: json['current_page'] as int?,
      from: json['from'] as int?,
      to: json['to'] as int?,
      total: json['total'] as int?,
      perPage: json['per_page'] as int?,
      lastPage: json['last_page'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'current_page': currentPage,
      'from': from,
      'to': to,
      'total': total,
      'per_page': perPage,
      'last_page': lastPage,
    };
  }
}


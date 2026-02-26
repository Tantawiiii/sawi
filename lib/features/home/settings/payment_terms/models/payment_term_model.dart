class PaymentTerm {
  final int paymentTermsId;
  final String paymentCondition;
  final int numberOfDaysDue;
  final String? description;
  final bool isActive;
  final String createdAt;
  final String updatedAt;

  PaymentTerm({
    required this.paymentTermsId,
    required this.paymentCondition,
    required this.numberOfDaysDue,
    this.description,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });

  factory PaymentTerm.fromJson(Map<String, dynamic> json) {
    final isActiveRaw = json['is_active'];
    final isActive = isActiveRaw is bool
        ? isActiveRaw
        : (isActiveRaw is int ? isActiveRaw == 1 : false);
    return PaymentTerm(
      paymentTermsId: json['payment_terms_id'] as int,
      paymentCondition: json['payment_condition'] as String? ?? '',
      numberOfDaysDue: json['number_of_days_due'] as int? ?? 0,
      description: json['description'] as String?,
      isActive: isActive,
      createdAt: json['created_at'] as String? ?? '',
      updatedAt: json['updated_at'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'payment_condition': paymentCondition,
      'number_of_days_due': numberOfDaysDue,
      'description': description,
      'is_active': isActive ? 1 : 0,
    };
  }
}

class PaymentTermsPagination {
  final int currentPage;
  final int from;
  final int to;
  final int total;
  final int perPage;
  final int lastPage;

  const PaymentTermsPagination({
    required this.currentPage,
    required this.from,
    required this.to,
    required this.total,
    required this.perPage,
    required this.lastPage,
  });

  factory PaymentTermsPagination.fromJson(Map<String, dynamic> json) {
    int? toInt(dynamic v) {
      if (v == null) return null;
      if (v is int) return v;
      if (v is num) return v.toInt();
      return null;
    }
    return PaymentTermsPagination(
      currentPage: toInt(json['current_page']) ?? 1,
      from: toInt(json['from']) ?? 0,
      to: toInt(json['to']) ?? 0,
      total: toInt(json['total']) ?? 0,
      perPage: toInt(json['per_page']) ?? 0,
      lastPage: toInt(json['last_page']) ?? 1,
    );
  }
}

class PaymentTermsResponseModel {
  final bool success;
  final String message;
  final List<PaymentTerm> data;
  final PaymentTermsPagination pagination;

  PaymentTermsResponseModel({
    required this.success,
    required this.message,
    required this.data,
    required this.pagination,
  });

  factory PaymentTermsResponseModel.fromJson(Map<String, dynamic> json) {
    final paginationJson = json['pagination'];
    final paginationMap = paginationJson is Map<String, dynamic>
        ? paginationJson
        : paginationJson is Map
            ? Map<String, dynamic>.from(paginationJson)
            : null;
    return PaymentTermsResponseModel(
      success: json['success'] as bool? ?? false,
      message: json['message'] as String? ?? '',
      data: (json['data'] as List<dynamic>?)
              ?.map((item) =>
                  PaymentTerm.fromJson(
                      (item is Map<String, dynamic>)
                          ? item
                          : Map<String, dynamic>.from(item)))
              .toList() ??
          [],
      pagination: paginationMap != null
          ? PaymentTermsPagination.fromJson(paginationMap)
          : const PaymentTermsPagination(
              currentPage: 1,
              from: 0,
              to: 0,
              total: 0,
              perPage: 4,
              lastPage: 1,
            ),
    );
  }
}

class CreatePaymentTermRequest {
  final String paymentCondition;
  final int numberOfDaysDue;
  final String? description;
  final bool isActive;

  CreatePaymentTermRequest({
    required this.paymentCondition,
    required this.numberOfDaysDue,
    this.description,
    required this.isActive,
  });

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = {
      'payment_condition': paymentCondition,
      'number_of_days_due': numberOfDaysDue,
      'is_active': isActive ? 1 : 0,
    };
    if (description != null && description!.isNotEmpty) {
      json['description'] = description;
    }
    return json;
  }
}

class UpdatePaymentTermRequest {
  final String? paymentCondition;
  final int? numberOfDaysDue;
  final String? description;
  final bool? isActive;

  UpdatePaymentTermRequest({
    this.paymentCondition,
    this.numberOfDaysDue,
    this.description,
    this.isActive,
  });

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = {};
    if (paymentCondition != null) {
      json['payment_condition'] = paymentCondition;
    }
    if (numberOfDaysDue != null) {
      json['number_of_days_due'] = numberOfDaysDue;
    }
    if (description != null) {
      json['description'] = description;
    }
    if (isActive != null) {
      json['is_active'] = isActive! ? 1 : 0;
    }
    return json;
  }
}


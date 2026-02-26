import 'payment_model.dart';
import '../../invoices/models/invoices_list_response_model.dart';

class PaymentsListResponseModel {
  final bool success;
  final String message;
  final List<PaymentModel> data;
  final PaginationModel pagination;

  PaymentsListResponseModel({
    required this.success,
    required this.message,
    required this.data,
    required this.pagination,
  });

  factory PaymentsListResponseModel.fromJson(Map<String, dynamic> json) {
    return PaymentsListResponseModel(
      success: json['success'] as bool? ?? false,
      message: json['message'] as String? ?? '',
      data: (json['data'] as List<dynamic>?)
              ?.map((item) => PaymentModel.fromJson(item as Map<String, dynamic>))
              .toList() ??
          [],
      pagination: PaginationModel.fromJson(
        json['pagination'] as Map<String, dynamic>,
      ),
    );
  }
}


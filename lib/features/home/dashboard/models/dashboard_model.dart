import 'client_model.dart';
import 'invoice_status_model.dart';
import 'payment_status_model.dart';
import 'revenue_model.dart';

class DashboardModel {
  final RevenueModel revenue;
  final InvoiceStatusModel invoiceStatus;
  final PaymentStatusModel paymentStatus;
  final List<ClientModel> topClients;

  DashboardModel({
    required this.revenue,
    required this.invoiceStatus,
    required this.paymentStatus,
    required this.topClients,
  });

  // Factory constructor for JSON deserialization
  factory DashboardModel.fromJson(Map<String, dynamic> json) {
    return DashboardModel(
      revenue: RevenueModel.fromJson(
        json['revenue'] as Map<String, dynamic>? ?? {},
      ),
      invoiceStatus: InvoiceStatusModel.fromJson(
        json['invoice_status'] as Map<String, dynamic>? ??
            json['invoiceStatus'] as Map<String, dynamic>? ??
            {},
      ),
      paymentStatus: PaymentStatusModel.fromJson(
        json['payment_status'] as Map<String, dynamic>? ??
            json['paymentStatus'] as Map<String, dynamic>? ??
            {},
      ),
      topClients: (json['top_clients'] as List<dynamic>? ??
              json['topClients'] as List<dynamic>? ??
              [])
          .map((client) => ClientModel.fromJson(client as Map<String, dynamic>))
          .toList(),
    );
  }

  // Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'revenue': revenue.toJson(),
      'invoice_status': invoiceStatus.toJson(),
      'payment_status': paymentStatus.toJson(),
      'top_clients': topClients.map((client) => client.toJson()).toList(),
    };
  }

  // Copy with method for immutability
  DashboardModel copyWith({
    RevenueModel? revenue,
    InvoiceStatusModel? invoiceStatus,
    PaymentStatusModel? paymentStatus,
    List<ClientModel>? topClients,
  }) {
    return DashboardModel(
      revenue: revenue ?? this.revenue,
      invoiceStatus: invoiceStatus ?? this.invoiceStatus,
      paymentStatus: paymentStatus ?? this.paymentStatus,
      topClients: topClients ?? this.topClients,
    );
  }
}


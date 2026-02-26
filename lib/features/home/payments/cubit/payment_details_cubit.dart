import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/dio_error_utils.dart';
import '../models/payment_model.dart';
import '../repository/payments_repository.dart';
import 'payment_details_state.dart';

class PaymentDetailsCubit extends Cubit<PaymentDetailsState> {
  final PaymentsRepository _repository;

  PaymentDetailsCubit({required PaymentsRepository repository})
    : _repository = repository,
      super(PaymentDetailsInitial());

  Future<void> getPaymentDetails({
    required int paymentId,
    String lang = 'en',
  }) async {
    if (isClosed) return;

    emit(PaymentDetailsLoading());
    try {
      final payment = await _repository.getPaymentDetails(
        paymentId: paymentId,
        lang: lang,
      );

      if (isClosed) return;

      if (!isClosed) {
        emit(PaymentDetailsSuccess(payment: payment));
      }
    } on DioException catch (e) {
      if (isClosed) return;

      if (e.response?.statusCode == 401) {
        final errorMessage =
            e.response?.data?['message'] as String? ??
            e.error?.toString() ??
            'Unauthenticated.';
        if (!isClosed) {
          emit(PaymentDetailsUnauthorized(message: errorMessage));
        }
      } else {
        final errorMessage = DioErrorUtils.getErrorMessage(e);
        if (!isClosed) {
          emit(PaymentDetailsError(message: errorMessage));
        }
      }
    } catch (e) {
      if (isClosed) return;

      final errorMessage = DioErrorUtils.getErrorMessage(e);
      if (!isClosed) {
        emit(PaymentDetailsError(message: errorMessage));
      }
    }
  }

  Future<void> updatePaymentStatus({
    required int paymentId,
    required String status,
    String lang = 'en',
  }) async {
    final currentState = state;
    PaymentModel? currentPayment;

    if (currentState is PaymentDetailsSuccess) {
      currentPayment = currentState.payment;
      if (isClosed) return;
      emit(PaymentStatusUpdating(payment: currentPayment));
    }

    try {
      await _repository.updatePaymentStatus(
        paymentId: paymentId,
        status: status,
        lang: lang,
      );

      if (isClosed) return;

      // Reload payment details to get updated data
      final updatedPayment = await _repository.getPaymentDetails(
        paymentId: paymentId,
        lang: lang,
      );

      if (isClosed) return;

      if (!isClosed) {
        emit(PaymentStatusUpdated(payment: updatedPayment));
        // Also emit success state to show updated payment
        emit(PaymentDetailsSuccess(payment: updatedPayment));
      }
    } on DioException catch (e) {
      if (isClosed) return;

      final errorMessage = DioErrorUtils.getErrorMessage(e);
      if (!isClosed && currentPayment != null) {
        emit(
          PaymentStatusUpdateError(
            message: errorMessage,
            payment: currentPayment,
          ),
        );
        // Revert to success state with old payment
        emit(PaymentDetailsSuccess(payment: currentPayment));
      } else if (!isClosed) {
        emit(PaymentDetailsError(message: errorMessage));
      }
    } catch (e) {
      if (isClosed) return;

      final errorMessage = DioErrorUtils.getErrorMessage(e);
      if (!isClosed && currentPayment != null) {
        emit(
          PaymentStatusUpdateError(
            message: errorMessage,
            payment: currentPayment,
          ),
        );
        emit(PaymentDetailsSuccess(payment: currentPayment));
      } else if (!isClosed) {
        emit(PaymentDetailsError(message: errorMessage));
      }
    }
  }

  Future<void> createPaymentTransaction({
    required int paymentId,
    required String paymentMethod,
    required double amountPaid,
    required DateTime paymentDate,
    bool isActive = true,
    String? notes,
    File? referenceImage,
    String lang = 'en',
  }) async {
    final currentState = state;
    PaymentModel? currentPayment;

    if (currentState is PaymentDetailsSuccess) {
      currentPayment = currentState.payment;
      if (isClosed) return;
      emit(PaymentTransactionAdding(payment: currentPayment));
    }

    try {
      await _repository.createPaymentTransaction(
        paymentId: paymentId,
        paymentMethod: paymentMethod,
        amountPaid: amountPaid,
        paymentDate: paymentDate,
        isActive: isActive,
        notes: notes,
        referenceImage: referenceImage,
        lang: lang,
      );

      if (isClosed) return;

      final updatedPayment = await _repository.getPaymentDetails(
        paymentId: paymentId,
        lang: lang,
      );

      if (isClosed) return;

      emit(PaymentTransactionAdded(payment: updatedPayment));
      emit(PaymentDetailsSuccess(payment: updatedPayment));
    } on DioException catch (e) {
      if (isClosed) return;

      final errorMessage = DioErrorUtils.getErrorMessage(e);
      if (!isClosed && currentPayment != null) {
        emit(
          PaymentTransactionError(
            message: errorMessage,
            payment: currentPayment,
          ),
        );
        emit(PaymentDetailsSuccess(payment: currentPayment));
      } else if (!isClosed) {
        emit(PaymentDetailsError(message: errorMessage));
      }
    } catch (e) {
      if (isClosed) return;

      final errorMessage = DioErrorUtils.getErrorMessage(e);
      if (!isClosed && currentPayment != null) {
        emit(
          PaymentTransactionError(
            message: errorMessage,
            payment: currentPayment,
          ),
        );
        emit(PaymentDetailsSuccess(payment: currentPayment));
      } else if (!isClosed) {
        emit(PaymentDetailsError(message: errorMessage));
      }
    }
  }

  Future<void> deletePaymentTransaction({
    required int transactionId,
    required int paymentId,
    String lang = 'en',
  }) async {
    final currentState = state;
    PaymentModel? currentPayment;

    if (currentState is PaymentDetailsSuccess) {
      currentPayment = currentState.payment;
      if (isClosed) return;
      emit(
        PaymentTransactionDeleting(
          payment: currentPayment,
          transactionId: transactionId,
        ),
      );
    }

    try {
      await _repository.deletePaymentTransaction(
        transactionId: transactionId,
        lang: lang,
      );

      if (isClosed) return;

      final updatedPayment = await _repository.getPaymentDetails(
        paymentId: paymentId,
        lang: lang,
      );

      if (isClosed) return;

      emit(PaymentTransactionDeleted(payment: updatedPayment));
      emit(PaymentDetailsSuccess(payment: updatedPayment));
    } on DioException catch (e) {
      if (isClosed) return;

      final errorMessage = DioErrorUtils.getErrorMessage(e);
      if (!isClosed && currentPayment != null) {
        emit(
          PaymentTransactionError(
            message: errorMessage,
            payment: currentPayment,
          ),
        );
        emit(PaymentDetailsSuccess(payment: currentPayment));
      } else if (!isClosed) {
        emit(PaymentDetailsError(message: errorMessage));
      }
    } catch (e) {
      if (isClosed) return;

      final errorMessage = DioErrorUtils.getErrorMessage(e);
      if (!isClosed && currentPayment != null) {
        emit(
          PaymentTransactionError(
            message: errorMessage,
            payment: currentPayment,
          ),
        );
        emit(PaymentDetailsSuccess(payment: currentPayment));
      } else if (!isClosed) {
        emit(PaymentDetailsError(message: errorMessage));
      }
    }
  }
}

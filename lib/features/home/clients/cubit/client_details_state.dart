part of 'client_details_cubit.dart';

abstract class ClientDetailsState {}

class ClientDetailsInitial extends ClientDetailsState {}

class ClientDetailsLoading extends ClientDetailsState {}

class ClientDetailsSuccess extends ClientDetailsState {
  final ClientDetailsModel client;

  ClientDetailsSuccess({required this.client});
}

class ClientDetailsError extends ClientDetailsState {
  final String message;

  ClientDetailsError({required this.message});
}

class ClientDetailsUpdating extends ClientDetailsState {}

class ClientDetailsUpdateSuccess extends ClientDetailsState {
  final ClientDetailsModel client;

  ClientDetailsUpdateSuccess({required this.client});
}

class ClientDetailsUpdateError extends ClientDetailsState {
  final String message;

  ClientDetailsUpdateError({required this.message});
}

class ClientDetailsDeleting extends ClientDetailsState {}

class ClientDetailsDeleteSuccess extends ClientDetailsState {}

class ClientDetailsDeleteError extends ClientDetailsState {
  final String message;

  ClientDetailsDeleteError({required this.message});
}


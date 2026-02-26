part of 'edit_client_cubit.dart';

abstract class EditClientState {}

class EditClientInitial extends EditClientState {}

class EditClientLoading extends EditClientState {}

class EditClientLoadSuccess extends EditClientState {
  final ClientDetailsModel client;

  EditClientLoadSuccess({required this.client});
}

class EditClientLoadError extends EditClientState {
  final String message;

  EditClientLoadError({required this.message});
}

class EditClientUpdating extends EditClientState {}

class EditClientUpdateSuccess extends EditClientState {
  final ClientDetailsModel client;

  EditClientUpdateSuccess({required this.client});
}

class EditClientUpdateError extends EditClientState {
  final String message;

  EditClientUpdateError({required this.message});
}

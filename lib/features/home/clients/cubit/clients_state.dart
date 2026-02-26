part of 'clients_cubit.dart';

abstract class ClientsState {}

class ClientsInitial extends ClientsState {}

class ClientsLoading extends ClientsState {}

class ClientsSuccess extends ClientsState {
  final List<ApiClientModel> clients;
  final ClientsPagination pagination;

  ClientsSuccess({
    required this.clients,
    required this.pagination,
  });
}

class ClientsError extends ClientsState {
  final String message;

  ClientsError({required this.message});
}

class ClientsCreating extends ClientsState {}

class ClientsCreateSuccess extends ClientsState {
  final Map<String, dynamic> clientData;

  ClientsCreateSuccess({required this.clientData});
}

class ClientsCreateError extends ClientsState {
  final String message;

  ClientsCreateError({required this.message});
}


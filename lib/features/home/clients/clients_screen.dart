import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/constant/app_colors.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';
import '../../../core/di/inject.dart' as di;
import '../../../core/localization/localization_provider.dart';
import '../../../core/localization/localization_service.dart';
import '../../../core/routing/app_routes.dart';
import '../../../core/shared/widgets/animated_list_item.dart';
import '../../../core/shared/widgets/primary_button.dart';
import 'cubit/clients_cubit.dart';
import 'models/api_client_model.dart';
import 'models/client_model.dart';
import 'ui/add_client_screen.dart';
import 'ui/widgets/client_search_filter_widget.dart';
import 'ui/widgets/client_card_widget.dart';
import 'ui/widgets/clients_list_shimmer_widget.dart';
import 'ui/widgets/pagination_dropdown_widget.dart';

class ClientsScreen extends StatefulWidget {
  const ClientsScreen({super.key});

  @override
  State<ClientsScreen> createState() => _ClientsScreenState();
}

class _ClientsScreenState extends State<ClientsScreen> {
  int _pageSize = 10;
  String? _email;
  String? _companyName;
  String? _clientUniqueNumber;
  String? _phone;
  String? _taxNumber;
  String? _clientName;

  void _handleSearch(
    BuildContext context,
    String companyName,
    String referenceNumber,
    String email,
    String phone,
    String taxNumber,
    String clientName,
  ) {
    setState(() {
      _companyName = companyName.isEmpty ? null : companyName;
      _clientUniqueNumber = referenceNumber.isEmpty ? null : referenceNumber;
      _email = email.isEmpty ? null : email;
      _phone = phone.isEmpty ? null : phone;
      _taxNumber = taxNumber.isEmpty ? null : taxNumber;
      _clientName = clientName.isEmpty ? null : clientName;
    });

    context.read<ClientsCubit>().getClients(
      lang: di.sl<LocalizationService>().currentLanguageCode,
      perPage: _pageSize,
      email: _email,
      companyName: _companyName,
      clientUniqueNumber: _clientUniqueNumber,
      phone: _phone,
      taxNumber: _taxNumber,
      clientName: _clientName,
    );
  }

  void _handleReset(BuildContext context) {
    setState(() {
      _email = null;
      _companyName = null;
      _clientUniqueNumber = null;
      _phone = null;
      _taxNumber = null;
      _clientName = null;
    });

    context.read<ClientsCubit>().getClients(
      lang: di.sl<LocalizationService>().currentLanguageCode,
      perPage: _pageSize,
    );
  }

  void _showClientMenu(BuildContext context, ApiClientModel client) {
    final loc = LocalizationProvider.localizationsOf(context);
    showModalBottomSheet(
      context: context,
      backgroundColor: context.appThemeColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (context) => Container(
        padding: EdgeInsets.all(24.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: Icon(Icons.edit, color: context.appThemeColors.textPrimary),
              title: Text(
                loc.editClientMenu,
                style: TextStyle(color: context.appThemeColors.textPrimary),
              ),
              onTap: () {
                Navigator.pop(context);
              
              },
            ),
            ListTile(
              leading: Icon(Icons.delete, color: AppColors.error),
              title: Text(
                loc.deleteClientMenu,
                style: TextStyle(color: AppColors.error),
              ),
              onTap: () {
                Navigator.pop(context);
                // Handle delete
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cubit = di.sl<ClientsCubit>();
    if (cubit.state is! ClientsSuccess) {
      cubit.getClients(
        lang: di.sl<LocalizationService>().currentLanguageCode,
        perPage: _pageSize,
      );
    }

    return BlocProvider.value(
      value: cubit,
      child: Scaffold(
        backgroundColor: context.appThemeColors.background,
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            Navigator.of(context)
                .push(
                  MaterialPageRoute(
                    builder: (_) => BlocProvider.value(
                      value: cubit,
                      child: const AddClientScreen(),
                    ),
                  ),
                )
                .then((_) {
                  if (!context.mounted) return;
                  cubit.getClients(
                    lang: di.sl<LocalizationService>().currentLanguageCode,
                    perPage: _pageSize,
                    email: _email,
                    companyName: _companyName,
                    clientUniqueNumber: _clientUniqueNumber,
                    phone: _phone,
                    taxNumber: _taxNumber,
                    clientName: _clientName,
                  );
                });
          },
          backgroundColor: AppColors.secondary,
          child: Icon(Icons.add, color: context.appThemeColors.textPrimary),
        ),
        body: SafeArea(
          child: BlocBuilder<ClientsCubit, ClientsState>(
            builder: (context, state) {
              if (state is ClientsLoading) {
                return const ClientsListShimmerWidget();
              }

              if (state is ClientsError) {
                final loc = LocalizationProvider.localizationsOf(context);
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.error_outline,
                        size: 64.sp,
                        color: AppColors.error,
                      ),
                      SizedBox(height: 16.h),
                      Text(
                        state.message,
                        style: TextStyle(
                          color: context.appThemeColors.textSecondary,
                          fontSize: 16.sp,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 24.h),
                      PrimaryButton(
                        title: loc.retry,
                        onPressed: () {
                          context.read<ClientsCubit>().getClients(
                            lang: di.sl<LocalizationService>().currentLanguageCode,
                            perPage: _pageSize,
                            email: _email,
                            companyName: _companyName,
                            clientUniqueNumber: _clientUniqueNumber,
                            phone: _phone,
                            taxNumber: _taxNumber,
                            clientName: _clientName,
                          );
                        },
                      ),
                    ],
                  ),
                );
              }

              if (state is ClientsSuccess) {
                final loc = LocalizationProvider.localizationsOf(context);
                final displayedClients = state.clients;

                return RefreshIndicator(
                  onRefresh: () async {
                    await context.read<ClientsCubit>().getClients(
                      lang: di.sl<LocalizationService>().currentLanguageCode,
                      perPage: _pageSize,
                      email: _email,
                      companyName: _companyName,
                      clientUniqueNumber: _clientUniqueNumber,
                      phone: _phone,
                      taxNumber: _taxNumber,
                      clientName: _clientName,
                      forceRefresh: true,
                    );
                  },
                  child: SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: EdgeInsets.all(8.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClientSearchFilterWidget(
                          onSearch:
                              (
                                companyName,
                                referenceNumber,
                                email,
                                phone,
                                taxNumber,
                                clientName,
                              ) => _handleSearch(
                                context,
                                companyName,
                                referenceNumber,
                                email,
                                phone,
                                taxNumber,
                                clientName,
                              ),
                          onReset: () => _handleReset(context),
                        ),
                        SizedBox(height: 24.h),

                        if (displayedClients.isEmpty)
                          Center(
                            child: Padding(
                              padding: EdgeInsets.all(24.w),
                              child: Text(
                                loc.noClientsFound,
                                style: TextStyle(
                                  color: context.appThemeColors.textSecondary,
                                  fontSize: 16.sp,
                                ),
                              ),
                            ),
                          )
                        else
                          ...displayedClients
                              .asMap()
                              .entries
                              .map(
                                (entry) => AnimatedListItem(
                                  index: entry.key,
                                  child: ClientCardWidget(
                                    client: _convertToClientModel(entry.value),
                                    onMenuTap: () => _showClientMenu(
                                      context,
                                      entry.value,
                                    ),
                                    onTap: () async {
                                      final deleted =
                                          await Navigator.of(context)
                                              .pushNamed<bool>(
                                        AppRoutes.clientDetails,
                                        arguments: entry.value.id,
                                      );
                                      if (!context.mounted) return;
                                      if (deleted == true) {
                                        context.read<ClientsCubit>().getClients(
                                              lang: di
                                                  .sl<LocalizationService>()
                                                  .currentLanguageCode,
                                              perPage: _pageSize,
                                              email: _email,
                                              companyName: _companyName,
                                              clientUniqueNumber:
                                                  _clientUniqueNumber,
                                              phone: _phone,
                                              taxNumber: _taxNumber,
                                              clientName: _clientName,
                                              forceRefresh: true,
                                            );
                                      }
                                    },
                                  ),
                                ),
                              ),
                        SizedBox(height: 24.h),
                        PaginationDropdownWidget(
                          currentPageSize: _pageSize,
                          onPageSizeChanged: (size) {
                            setState(() {
                              _pageSize = size;
                            });
                            context.read<ClientsCubit>().getClients(
                              lang: di.sl<LocalizationService>().currentLanguageCode,
                              perPage: size,
                              email: _email,
                              companyName: _companyName,
                              clientUniqueNumber: _clientUniqueNumber,
                              phone: _phone,
                              taxNumber: _taxNumber,
                              clientName: _clientName,
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                );
              }

              return const SizedBox.shrink();
            },
          ),
        ),
      ),
    );
  }

  ClientModel _convertToClientModel(ApiClientModel apiClient) {
    return ClientModel(
      id: apiClient.id.toString(),
      clientId: apiClient.clientUniqueNumber,
      companyName: apiClient.clientName,
      email: apiClient.contact?.primaryContactEmail ?? '',
      phone: apiClient.contact?.primaryContactNumber ?? '',
      taxNumber: apiClient.taxNumber,
      referenceNumber: apiClient.clientUniqueNumber,
      totalBalance:
          double.tryParse(apiClient.financial?.totalBalance ?? '0') ?? 0.0,
      latePayments: int.tryParse(apiClient.financial?.latePayments ?? '0') ?? 0,
      status: _parseStatus(apiClient.clientStatus),
    );
  }

  ClientStatus _parseStatus(String status) {
    switch (status.toLowerCase()) {
      case 'active':
        return ClientStatus.paid;
      case 'blocked':
      case 'inactive':
      default:
        return ClientStatus.pending;
    }
  }
}

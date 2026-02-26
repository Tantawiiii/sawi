import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/constant/app_colors.dart';
import '../../../../core/network/api_constants.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';
import '../../../../core/di/inject.dart' as di;
import '../../../../core/localization/localization_provider.dart';
import '../../../../core/localization/localization_service.dart';
import '../../../../core/shared/widgets/primary_button.dart';
import '../cubit/client_details_cubit.dart';
import '../cubit/edit_client_cubit.dart';
import '../models/client_details_model.dart';
import 'edit_client_screen.dart';
import 'widgets/client_details_shimmer_widget.dart';

class ClientDetailsScreen extends StatelessWidget {
  final int clientId;

  const ClientDetailsScreen({super.key, required this.clientId});

  @override
  Widget build(BuildContext context) {
    final loc = LocalizationProvider.localizationsOf(context);
    return BlocProvider(
      create: (context) =>
          di.sl<ClientDetailsCubit>()..getClientDetails(clientId),
      child: Scaffold(
        backgroundColor: context.appThemeColors.background,
        appBar: AppBar(
          leading: IconButton(
            icon: Icon(Icons.arrow_back, color: context.appThemeColors.textPrimary),
            onPressed: () => Navigator.of(context).pop(),
          ),
          title: Text(
            loc.clients,
            style: TextStyle(
              color: context.appThemeColors.textPrimary,
              fontSize: 18.sp,
              fontWeight: FontWeight.w700,
            ),
          ),
          centerTitle: true,
          actions: [
            BlocBuilder<ClientDetailsCubit, ClientDetailsState>(
              builder: (context, state) {
                if (state is ClientDetailsSuccess) {
                  return Row(
                    children: [
                      IconButton(
                        icon: Icon(Icons.edit, color: context.appThemeColors.textPrimary),
                        onPressed: () =>
                            _navigateToEditScreen(context, state.client),
                      ),
                      IconButton(
                        icon: Icon(Icons.delete, color: AppColors.error),
                        onPressed: () =>
                            _showDeleteConfirmation(context, clientId),
                      ),
                    ],
                  );
                }
                return const SizedBox.shrink();
              },
            ),
          ],
        ),
        body: BlocBuilder<ClientDetailsCubit, ClientDetailsState>(
          builder: (context, state) {
            if (state is ClientDetailsLoading) {
              return const ClientDetailsShimmerWidget();
            }

            if (state is ClientDetailsError) {
              if (kDebugMode) {
                print(state.message);
              }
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
                        context.read<ClientDetailsCubit>().getClientDetails(
                          clientId,
                        );
                      },
                    ),
                  ],
                ),
              );
            }

            if (state is ClientDetailsSuccess) {
              return SingleChildScrollView(
                padding: EdgeInsets.all(2.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildHeader(context, state.client),
                    SizedBox(height: 24.h),
                    _buildBasicInfo(context, loc, state.client),
                    SizedBox(height: 24.h),
                    _buildContactInfo(context, loc, state.client),
                    SizedBox(height: 24.h),
                    _buildFinancialInfo(context, loc, state.client),
                    if (state.client.banking != null) ...[
                      SizedBox(height: 24.h),
                      _buildBankingInfo(context, loc, state.client),
                    ],
                    if (state.client.documents.isNotEmpty) ...[
                      SizedBox(height: 24.h),
                      _buildDocuments(context, loc, state.client),
                    ],
                    if (state.client.histories.isNotEmpty) ...[
                      SizedBox(height: 24.h),
                      _buildHistory(context, loc, state.client),
                    ],
                  ],
                ),
              );
            }

            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, ClientDetailsModel client) {
    final c = context.appThemeColors;
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: c.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: c.border.withValues(alpha: 0.3), width: 1),
      ),
      child: Row(
        children: [
          Container(
            width: 64.w,
            height: 64.h,
            decoration: BoxDecoration(
              color: AppColors.secondary,
              borderRadius: BorderRadius.circular(16.r),
            ),
            child: Center(
              child: Text(
                _getInitials(client.clientName),
                style: TextStyle(
                  color: c.textPrimary,
                  fontSize: 24.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  client.clientName,
                  style: TextStyle(
                    color: c.textPrimary,
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  client.clientUniqueNumber,
                  style: TextStyle(
                    color: c.textTertiary,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
          _buildStatusBadge(context, client.clientStatus),
        ],
      ),
    );
  }

  Widget _buildStatusBadge(BuildContext context, String status) {
    Color statusColor;
    switch (status.toLowerCase()) {
      case 'active':
        statusColor = AppColors.success;
        break;
      case 'blocked':
        statusColor = AppColors.error;
        break;
      case 'inactive':
      default:
        statusColor = AppColors.warning;
        break;
    }

    final c = context.appThemeColors;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: statusColor,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Text(
        status.toUpperCase(),
        style: TextStyle(
          color: c.textPrimary,
          fontSize: 12.sp,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  Widget _buildBasicInfo(BuildContext context, dynamic loc, ClientDetailsModel client) {
    return _buildSection(
      context,
      title: loc.basicInformation,
      children: [
        if (client.companyLegalName != null) ...[
          if (client.companyLegalName!.companyLegalNameAr != null)
            _buildInfoRow(context, loc.companyLegalNameAr, client.companyLegalName!.companyLegalNameAr!),
          if (client.companyLegalName!.companyLegalNameEn != null)
            _buildInfoRow(context, loc.companyLegalNameEn, client.companyLegalName!.companyLegalNameEn!),
        ],
        if (client.taxNumber != null)
          _buildInfoRow(context, loc.taxNumber, client.taxNumber!),
        if (client.streetAddress1 != null)
          _buildInfoRow(context, loc.address, client.streetAddress1!),
        if (client.companyNationalAddress != null)
          _buildInfoRow(context, loc.nationalAddress, client.companyNationalAddress!),
        _buildInfoRow(
          context,
          loc.companyType,
          client.isCompany == 1 ? loc.company : loc.individual,
        ),
      ],
    );
  }

  Widget _buildContactInfo(BuildContext context, dynamic loc, ClientDetailsModel client) {
    if (client.contact == null) return const SizedBox.shrink();

    return _buildSection(
      context,
      title: loc.contactInformation,
      children: [
        if (client.contact!.primaryContactEmail != null)
          _buildInfoRow(context, loc.email, client.contact!.primaryContactEmail!),
        if (client.contact!.primaryContactNumber != null)
          _buildInfoRow(context, loc.phone, client.contact!.primaryContactNumber!),
        if (client.contact!.secondaryContactEmail != null)
          _buildInfoRow(context, loc.secondaryEmail, client.contact!.secondaryContactEmail!),
        if (client.contact!.secondaryContactNumber != null)
          _buildInfoRow(context, loc.secondaryPhone, client.contact!.secondaryContactNumber!),
      ],
    );
  }

  Widget _buildFinancialInfo(BuildContext context, dynamic loc, ClientDetailsModel client) {
    if (client.financial == null) return const SizedBox.shrink();

    return _buildSection(
      context,
      title: loc.financialInformation,
      children: [
        _buildInfoRow(
          context,
          loc.totalBalance,
          '${loc.sar} ${_formatNumber(client.financial!.totalBalance)}',
        ),
        _buildInfoRow(
          context,
          loc.latePayments,
          '${loc.sar} ${_formatNumber(client.financial!.latePayments)}',
          valueColor: AppColors.error,
        ),
        _buildInfoRow(
          context,
          loc.totalInvoices,
          client.financial!.totalInvoices.toString(),
        ),
      ],
    );
  }

  Widget _buildBankingInfo(BuildContext context, dynamic loc, ClientDetailsModel client) {
    return _buildSection(
      context,
      title: loc.bankingInformation,
      children: [
        if (client.banking!.bankIbanNumber != null)
          _buildInfoRow(context, loc.ibanNumber, client.banking!.bankIbanNumber!),
      ],
    );
  }

  Widget _buildDocuments(BuildContext context, dynamic loc, ClientDetailsModel client) {
    final c = context.appThemeColors;
    return _buildSection(
      context,
      title: loc.documents,
      children: client.documents.map((doc) {
        final hasFile = doc.filePath != null && doc.filePath!.isNotEmpty;
        final path = hasFile && doc.filePath!.startsWith('/')
            ? doc.filePath!.substring(1)
            : doc.filePath;
        final url = hasFile
            ? '${ApiConstants.baseUrl}/storage/$path'
            : null;

        return Padding(
          padding: EdgeInsets.only(bottom: 12.h),
          child: InkWell(
            onTap: hasFile && url != null
                ? () => _openDocument(context, url)
                : null,
            borderRadius: BorderRadius.circular(12.r),
            child: Container(
              padding: EdgeInsets.all(12.w),
              decoration: BoxDecoration(
                color: c.surfaceVariant,
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.description,
                    color: c.textSecondary,
                    size: 24.sp,
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          doc.documentType.replaceAll('_', ' ').toUpperCase(),
                          style: TextStyle(
                            color: c.textPrimary,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        if (doc.uploadDate.isNotEmpty)
                          Text(
                            doc.uploadDate,
                            style: TextStyle(
                              color: c.textTertiary,
                              fontSize: 12.sp,
                            ),
                          ),
                      ],
                    ),
                  ),
                  if (hasFile)
                    Icon(
                      Icons.open_in_new,
                      color: c.textSecondary,
                      size: 20.sp,
                    ),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Future<void> _openDocument(BuildContext context, String url) async {
    try {
      final uri = Uri.parse(url);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(LocalizationProvider.localizationsOf(context).cannotOpenDocument),
            backgroundColor: AppColors.error,
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(LocalizationProvider.localizationsOf(context).errorOpeningDocument),
            backgroundColor: AppColors.error,
          ),
        );
      }
    }
  }

  Widget _buildHistory(BuildContext context, dynamic loc, ClientDetailsModel client) {
    final c = context.appThemeColors;
    return _buildSection(
      context,
      title: loc.history,
      children: client.histories.map((history) {
        return Padding(
          padding: EdgeInsets.only(bottom: 12.h),
          child: Container(
            padding: EdgeInsets.all(12.w),
            decoration: BoxDecoration(
              color: c.surfaceVariant,
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Row(
              children: [
                Icon(
                  _getHistoryIcon(history.actionType),
                  color: c.textSecondary,
                  size: 24.sp,
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        history.actionType.toUpperCase(),
                        style: TextStyle(
                          color: c.textPrimary,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        history.createdDate,
                        style: TextStyle(
                          color: c.textTertiary,
                          fontSize: 12.sp,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildSection(BuildContext context, {
    required String title,
    required List<Widget> children,
  }) {
    final c = context.appThemeColors;
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: c.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: c.border.withValues(alpha: 0.3), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              color: c.textPrimary,
              fontSize: 18.sp,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 16.h),
          ...children,
        ],
      ),
    );
  }

  Widget _buildInfoRow(BuildContext context, String label, String value, {Color? valueColor}) {
    final c = context.appThemeColors;
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: TextStyle(
                color: c.textSecondary,
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              value,
              style: TextStyle(
                color: valueColor ?? c.textPrimary,
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.end,
            ),
          ),
        ],
      ),
    );
  }

  String _getInitials(String name) {
    final words = name.split(' ');
    if (words.length >= 2) {
      return '${words[0][0]}${words[1][0]}'.toUpperCase();
    }
    return name.length >= 2
        ? name.substring(0, 2).toUpperCase()
        : name.toUpperCase();
  }

  String _formatNumber(String number) {
    final numValue = double.tryParse(number) ?? 0.0;
    return numValue
        .toStringAsFixed(2)
        .replaceAllMapped(
          RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
          (Match m) => '${m[1]},',
        );
  }

  IconData _getHistoryIcon(String actionType) {
    switch (actionType.toLowerCase()) {
      case 'created':
        return Icons.add_circle_outline;
      case 'updated':
        return Icons.edit_outlined;
      case 'blocked':
        return Icons.block;
      case 'deactivated':
        return Icons.remove_circle_outline;
      default:
        return Icons.history;
    }
  }

  void _navigateToEditScreen(BuildContext context, ClientDetailsModel client) {
    Navigator.of(context)
        .push(
          MaterialPageRoute(
            builder: (context) => BlocProvider(
              create: (_) =>
                  di.sl<EditClientCubit>()..getClient(client.id),
              child: EditClientScreen(client: client),
            ),
          ),
        )
        .then((_) {
          if (context.mounted) {
            context.read<ClientDetailsCubit>().getClientDetails(clientId);
          }
        });
  }

  void _showDeleteConfirmation(BuildContext context, int clientId) {
    final loc = LocalizationProvider.localizationsOf(context);
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return BlocProvider.value(
          value: context.read<ClientDetailsCubit>(),
          child: BlocListener<ClientDetailsCubit, ClientDetailsState>(
            listener: (context, state) {
              if (state is ClientDetailsDeleteSuccess) {
                final loc = LocalizationProvider.localizationsOf(context);
                Navigator.of(dialogContext).pop();
                Navigator.of(context).pop(true);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(loc.clientDeletedSuccessfully),
                    backgroundColor: AppColors.success,
                  ),
                );
              } else if (state is ClientDetailsDeleteError) {
                Navigator.of(dialogContext).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(state.message),
                    backgroundColor: AppColors.error,
                  ),
                );
              }
            },
            child: AlertDialog(
              backgroundColor: context.appThemeColors.surface,
              title: Text(
                loc.deleteClient,
                style: TextStyle(
                  color: context.appThemeColors.textPrimary,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
              content: Text(
                loc.deleteClientConfirmation,
                style: TextStyle(
                  color: context.appThemeColors.textSecondary,
                  fontSize: 14.sp,
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(dialogContext).pop(),
                  child: Text(
                    loc.cancel,
                    style: TextStyle(color: context.appThemeColors.textSecondary),
                  ),
                ),
                BlocBuilder<ClientDetailsCubit, ClientDetailsState>(
                  builder: (context, state) {
                    final isLoading = state is ClientDetailsDeleting;
                    return TextButton(
                      onPressed: isLoading
                          ? null
                          : () {
                              context.read<ClientDetailsCubit>().deleteClient(
                                clientId: clientId,
                                lang: di.sl<LocalizationService>().currentLanguageCode,
                              );
                            },
                      child: isLoading
                          ? SizedBox(
                              width: 16.w,
                              height: 16.h,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  AppColors.error,
                                ),
                              ),
                            )
                          : Text(
                              loc.delete,
                              style: TextStyle(color: AppColors.error),
                            ),
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

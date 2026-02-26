import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constant/app_colors.dart';
import '../../../../core/network/api_constants.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';
import '../../../../core/di/inject.dart' as di;
import '../../../../core/localization/app_localizations.dart';
import '../../../../core/localization/localization_provider.dart';
import '../../../../core/shared/widgets/primary_button.dart';
import '../../../../core/localization/localization_service.dart';
import '../cubit/product_details_cubit.dart';
import '../cubit/edit_product_cubit.dart';
import '../models/product_details_model.dart';
import 'edit_product_screen.dart';
import 'widgets/product_details_shimmer_widget.dart';

class ProductDetailsScreen extends StatelessWidget {
  final int productId;

  const ProductDetailsScreen({super.key, required this.productId});

  @override
  Widget build(BuildContext context) {
    final loc = LocalizationProvider.localizationsOf(context);
    final lang = di.sl<LocalizationService>().currentLanguageCode;
    return BlocProvider(
      create: (context) =>
          di.sl<ProductDetailsCubit>()
            ..getProductDetails(productId: productId, lang: lang),
      child: Scaffold(
        backgroundColor: context.appThemeColors.background,
        appBar: AppBar(
          leading: IconButton(
            icon: Icon(
              Icons.arrow_back,
              color: context.appThemeColors.textPrimary,
            ),
            onPressed: () => Navigator.of(context).pop(),
          ),
          title: Text(
            loc.products,
            style: TextStyle(
              color: context.appThemeColors.textPrimary,
              fontSize: 18.sp,
              fontWeight: FontWeight.w700,
            ),
          ),
          centerTitle: true,
          actions: [
            BlocBuilder<ProductDetailsCubit, ProductDetailsState>(
              builder: (context, state) {
                if (state is ProductDetailsSuccess) {
                  return Row(
                    children: [
                      IconButton(
                        icon: Icon(
                          Icons.edit,
                          color: context.appThemeColors.textPrimary,
                        ),
                        onPressed: () =>
                            _navigateToEditScreen(context, state.product),
                      ),
                      IconButton(
                        icon: Icon(Icons.delete, color: AppColors.error),
                        onPressed: () =>
                            _showDeleteConfirmation(context, productId),
                      ),
                    ],
                  );
                }
                return const SizedBox.shrink();
              },
            ),
          ],
        ),
        body: BlocBuilder<ProductDetailsCubit, ProductDetailsState>(
          builder: (context, state) {
            if (state is ProductDetailsLoading) {
              return const ProductDetailsShimmerWidget();
            }

            if (state is ProductDetailsError) {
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
                        context.read<ProductDetailsCubit>().getProductDetails(
                          productId: productId,
                          lang: di.sl<LocalizationService>().currentLanguageCode,
                        );
                      },
                    ),
                  ],
                ),
              );
            }

            if (state is ProductDetailsSuccess) {
              return SingleChildScrollView(
                padding: EdgeInsets.all(16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildHeader(context, loc, state.product),
                    SizedBox(height: 24.h),
                    _buildBasicInfo(context, loc, state.product),
                    SizedBox(height: 24.h),
                    _buildPricingInfo(context, loc, state.product),
                    if (state.product.barcodeText != null ||
                        state.product.barcodeImage != null) ...[
                      SizedBox(height: 24.h),
                      _buildBarcodeInfo(context, loc, state.product),
                    ],
                  ],
                ),
              );
            }

            final cubit = context.read<ProductDetailsCubit>();
            if ((state is ProductDetailsDeleting ||
                    state is ProductDetailsDeleteError) &&
                cubit.lastProduct != null) {
              final product = cubit.lastProduct!;
              return SingleChildScrollView(
                padding: EdgeInsets.all(16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildHeader(context, loc, product),
                    SizedBox(height: 24.h),
                    _buildBasicInfo(context, loc, product),
                    SizedBox(height: 24.h),
                    _buildPricingInfo(context, loc, product),
                    if (product.barcodeText != null ||
                        product.barcodeImage != null) ...[
                      SizedBox(height: 24.h),
                      _buildBarcodeInfo(context, loc, product),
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

  Widget _buildHeader(
    BuildContext context,
    AppLocalizations loc,
    ProductDetailsModel product,
  ) {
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
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name,
                  style: TextStyle(
                    color: c.textPrimary,
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  product.serialNumber,
                  style: TextStyle(
                    color: c.textTertiary,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
          _buildStatusBadge(context, loc, product.isActive),
        ],
      ),
    );
  }

  Widget _buildStatusBadge(
    BuildContext context,
    AppLocalizations loc,
    bool isActive,
  ) {
    final c = context.appThemeColors;
    final statusColor = isActive ? AppColors.success : AppColors.error;
    final statusText = isActive ? loc.active : loc.inactive;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: statusColor,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Text(
        statusText,
        style: TextStyle(
          color: c.textPrimary,
          fontSize: 12.sp,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  Widget _buildBasicInfo(
    BuildContext context,
    AppLocalizations loc,
    ProductDetailsModel product,
  ) {
    return _buildSection(
      context,
      title: loc.basicInformation,
      children: [
        if (product.description != null)
          _buildInfoRow(context, loc.description, product.description!),
        if (product.company != null)
          _buildInfoRow(context, loc.company, product.company!),
        if (product.unitMeasure != null)
          _buildInfoRow(context, loc.unitMeasure, product.unitMeasure!),
        if (product.productType != null)
          _buildInfoRow(context, loc.productTypeOptional, product.productType!),
      ],
    );
  }

  Widget _buildPricingInfo(
    BuildContext context,
    AppLocalizations loc,
    ProductDetailsModel product,
  ) {
    return _buildSection(
      context,
      title: loc.pricingInformation,
      children: [
        _buildInfoRow(
          context,
          loc.unitPrice,
          '${loc.sar} ${_formatNumber(product.priceAsDouble)}',
        ),
        if (product.taxSetting != null)
          _buildInfoRow(
            context,
            loc.taxSetting,
            '${product.taxSetting!.name} (${product.taxSetting!.percentage}%)',
          ),
      ],
    );
  }

  Widget _buildBarcodeInfo(
    BuildContext context,
    AppLocalizations loc,
    ProductDetailsModel product,
  ) {
    final c = context.appThemeColors;
    return _buildSection(
      context,
      title: loc.barcodeInformation,
      children: [
        if (product.barcodeText != null)
          _buildInfoRow(context, loc.barcodeText, product.barcodeText!),
        if (product.barcodeImage != null) ...[
          Padding(
            padding: EdgeInsets.only(bottom: 8.h),
            child: Text(
              loc.barcodeImage,
              style: TextStyle(
                color: c.textSecondary,
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          ClipRRect(
            borderRadius: BorderRadius.circular(12.r),
            child: Container(
              width: double.infinity,
              height: 160.h,
              color: c.surfaceVariant,
              child: CachedNetworkImage(
                imageUrl: _barcodeImageUrl(product.barcodeImage!),
                fit: BoxFit.contain,
                placeholder: (context, url) => Center(
                  child: SizedBox(
                    width: 24.w,
                    height: 24.h,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: AppColors.secondary,
                    ),
                  ),
                ),
                errorWidget: (context, url, error) => Center(
                  child: Icon(
                    Icons.qr_code_2,
                    color: c.textSecondary,
                    size: 48.sp,
                  ),
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }

  String _barcodeImageUrl(String path) {
    final p = path.startsWith('/') ? path.substring(1) : path;
    final base = Uri.parse(ApiConstants.baseUrl).origin;
    final url = '$base/storage/$p';
    print('_barcodeImageUrl: $url');
    return url;
  }

  Widget _buildSection(
    BuildContext context, {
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

  Widget _buildInfoRow(BuildContext context, String label, String value) {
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
                color: c.textPrimary,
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

  String _formatNumber(double number) {
    return number
        .toStringAsFixed(2)
        .replaceAllMapped(
          RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
          (Match m) => '${m[1]},',
        );
  }

  void _navigateToEditScreen(
    BuildContext context,
    ProductDetailsModel product,
  ) {
    final cubit = context.read<ProductDetailsCubit>();
    Navigator.of(context)
        .push(
          MaterialPageRoute(
            builder: (context) => BlocProvider(
              create: (_) =>
                  di.sl<EditProductCubit>()..loadProduct(product.id),
              child: BlocProvider.value(
                value: cubit,
                child: EditProductScreen(product: product),
              ),
            ),
          ),
        )
        .then((_) {
          if (context.mounted) {
            context.read<ProductDetailsCubit>().getProductDetails(
              productId: productId,
              lang: di.sl<LocalizationService>().currentLanguageCode,
            );
          }
        });
  }

  void _showDeleteConfirmation(BuildContext context, int productId) {
    final loc = LocalizationProvider.localizationsOf(context);
    final screenContext = context;
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext dialogContext) {
        return BlocProvider.value(
          value: context.read<ProductDetailsCubit>(),
          child: BlocListener<ProductDetailsCubit, ProductDetailsState>(
            listener: (listenerContext, state) {
              if (state is ProductDetailsDeleteSuccess) {
                Navigator.of(dialogContext).pop();
                Navigator.of(screenContext).pop(true);
                ScaffoldMessenger.of(screenContext).showSnackBar(
                  SnackBar(
                    content: Text(loc.productDeletedSuccessfully),
                    backgroundColor: AppColors.success,
                  ),
                );
              } else if (state is ProductDetailsDeleteError) {
                Navigator.of(dialogContext).pop();
                ScaffoldMessenger.of(screenContext).showSnackBar(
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
                loc.deleteProduct,
                style: TextStyle(
                  color: context.appThemeColors.textPrimary,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
              content: Text(
                loc.deleteProductConfirmation,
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
                    style: TextStyle(
                      color: context.appThemeColors.textSecondary,
                    ),
                  ),
                ),
                BlocBuilder<ProductDetailsCubit, ProductDetailsState>(
                  builder: (context, state) {
                    final isLoading = state is ProductDetailsDeleting;
                    return TextButton(
                      onPressed: isLoading
                          ? null
                          : () {
                              context.read<ProductDetailsCubit>().deleteProduct(
                                productId: productId,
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

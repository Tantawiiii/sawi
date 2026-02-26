import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/constant/app_colors.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';
import '../../../core/di/inject.dart' as di;
import '../../../core/localization/localization_provider.dart';
import '../../../core/localization/localization_service.dart';
import '../settings/product_settings/repository/product_settings_repository.dart';
import '../../../core/routing/app_routes.dart';
import '../../../core/shared/widgets/animated_list_item.dart';
import '../../../core/shared/widgets/primary_button.dart';
import 'cubit/products_cubit.dart';
import 'ui/widgets/product_search_filter_widget.dart';
import 'ui/widgets/product_card_widget.dart';
import 'ui/widgets/products_list_shimmer_widget.dart';
import '../payments/ui/widgets/pagination_widget.dart';

class ProductsScreen extends StatefulWidget {
  const ProductsScreen({super.key});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  int _pageSize = 10;
  String? _serialNumber;
  String? _productName;
  String? _barcode;
  String? _category;
  List<String> _categories = [];

  ProductsCubit get _cubit => di.sl<ProductsCubit>();

  @override
  void initState() {
    super.initState();
    _loadCategories();
  }

  Future<void> _loadCategories() async {
    final repo = di.sl<ProductSettingsRepository>();
    try {
      final types = await repo.getProductTypes(
        lang: di.sl<LocalizationService>().currentLanguageCode,
      );
      if (!mounted) return;
      setState(() {
        _categories =
            types.map((t) => t.name).toSet().toList();
      });
    } catch (_) {
      // Silently ignore; filter will just have no categories
    }
  }

  void _handleSearch(
    BuildContext context,
    String serialNumber,
    String productName,
    String barcode,
    String category,
  ) {
    if (category.isNotEmpty && !_categories.contains(category)) {
      final loc = LocalizationProvider.localizationsOf(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(loc.invalidCategory)),
      );
      return;
    }

    setState(() {
      _serialNumber = serialNumber.isEmpty ? null : serialNumber;
      _productName = productName.isEmpty ? null : productName;
      _barcode = barcode.isEmpty ? null : barcode;
      _category = category.isEmpty ? null : category;
    });

    _cubit.getProducts(
      lang: di.sl<LocalizationService>().currentLanguageCode,
      perPage: _pageSize,
      serialNumber: _serialNumber,
      barcode: _barcode,
      name: _productName,
      category: _category,
    );
  }

  void _handleReset(BuildContext context) {
    setState(() {
      _serialNumber = null;
      _productName = null;
      _barcode = null;
      _category = null;
    });

    _cubit.getProducts(
      lang: di.sl<LocalizationService>().currentLanguageCode,
      perPage: _pageSize,
    );
  }

  void _handleAddProduct(BuildContext context) async {
    final result = await Navigator.of(context).pushNamed<bool?>(
      AppRoutes.createProduct,
    );
    if (result == true && mounted) {
      _cubit.getProducts(
        lang: di.sl<LocalizationService>().currentLanguageCode,
        perPage: _pageSize,
        serialNumber: _serialNumber,
        barcode: _barcode,
        name: _productName,
        category: _category,
        forceRefresh: true,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final cubit = _cubit;
    if (cubit.state is! ProductsSuccess) {
      cubit.getProducts(
        lang: di.sl<LocalizationService>().currentLanguageCode,
        perPage: _pageSize,
      );
    }

    return BlocProvider.value(
      value: cubit,
      child: Scaffold(
        backgroundColor: context.appThemeColors.background,
        floatingActionButton: FloatingActionButton(
          onPressed: () => _handleAddProduct(context),
          backgroundColor: AppColors.secondary,
          child: Icon(Icons.add, color: context.appThemeColors.textPrimary, size: 28.sp),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
        body: SafeArea(
          child: BlocBuilder<ProductsCubit, ProductsState>(
            builder: (context, state) {
              if (state is ProductsLoading) {
                return const ProductsListShimmerWidget();
              }

              if (state is ProductsError) {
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
                          context.read<ProductsCubit>().getProducts(
                            lang: di.sl<LocalizationService>().currentLanguageCode,
                            perPage: _pageSize,
                            serialNumber: _serialNumber,
                            barcode: _barcode,
                            name: _productName,
                            category: _category,
                          );
                        },
                      ),
                    ],
                  ),
                );
              }

              if (state is ProductsSuccess) {
                final loc = LocalizationProvider.localizationsOf(context);
                final allProducts = state.products;
                final displayedProducts = _category != null && _category!.isNotEmpty
                    ? allProducts
                        .where((p) => p.productType == _category)
                        .toList()
                    : allProducts;

                return RefreshIndicator(
                  onRefresh: () async {
                    await context.read<ProductsCubit>().getProducts(
                      lang: di.sl<LocalizationService>().currentLanguageCode,
                      perPage: _pageSize,
                      serialNumber: _serialNumber,
                      barcode: _barcode,
                      name: _productName,
                      category: _category,
                      forceRefresh: true,
                    );
                  },
                  child: SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: EdgeInsets.all(8.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ProductSearchFilterWidget(
                          onSearch: (sn, name, barcode, category) =>
                              _handleSearch(context, sn, name, barcode, category),
                          onReset: () => _handleReset(context),
                          categories: _categories,
                        ),
                        SizedBox(height: 24.h),
                        if (displayedProducts.isEmpty)
                          Center(
                            child: Padding(
                              padding: EdgeInsets.all(24.w),
                              child: Text(
                                loc.noProductsFound,
                                style: TextStyle(
                                  color: context.appThemeColors.textSecondary,
                                  fontSize: 16.sp,
                                ),
                              ),
                            ),
                          )
                        else
                          ...displayedProducts
                              .asMap()
                              .entries
                              .map(
                                (entry) => AnimatedListItem(
                                  index: entry.key,
                                  child: ProductCardWidget(
                                    product: entry.value,
                                    onTap: () async {
                                      final result =
                                          await Navigator.of(context).pushNamed(
                                        AppRoutes.productDetails,
                                        arguments: entry.value.id,
                                      );
                                      if (result == true && context.mounted) {
                                        context.read<ProductsCubit>().getProducts(
                                              lang: di
                                                  .sl<LocalizationService>()
                                                  .currentLanguageCode,
                                              perPage: _pageSize,
                                              serialNumber: _serialNumber,
                                              barcode: _barcode,
                                              name: _productName,
                                              category: _category,
                                              forceRefresh: true,
                                            );
                                      }
                                    },
                                  ),
                                ),
                              ),
                        SizedBox(height: 24.h),
                        PaginationWidget(
                          currentPageSize: _pageSize,
                          onPageSizeChanged: (size) {
                            setState(() {
                              _pageSize = size;
                            });
                            context.read<ProductsCubit>().getProducts(
                              lang: di.sl<LocalizationService>().currentLanguageCode,
                              perPage: size,
                              serialNumber: _serialNumber,
                              barcode: _barcode,
                              name: _productName,
                              category: _category,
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
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/constant/app_colors.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';
import '../../../../../core/constant/app_texts.dart';
import '../../../../../core/di/inject.dart' as di;
import '../../../../../core/localization/localization_provider.dart';
import '../../../../../core/localization/localization_service.dart';
import '../../../../../core/utils/toast_utils.dart';
import '../../../../../core/shared/widgets/primary_button.dart';
import 'cubit/tax_settings_cubit.dart';
import 'models/tax_settings_model.dart';
import 'ui/widgets/add_new_tax_section_widget.dart';
import 'ui/widgets/pagination_widget.dart';
import 'ui/widgets/tax_list_table_widget.dart';

class TaxSettingsScreen extends StatefulWidget {
  const TaxSettingsScreen({super.key});

  @override
  State<TaxSettingsScreen> createState() => _TaxSettingsScreenState();
}

class _TaxSettingsScreenState extends State<TaxSettingsScreen> {
  final TextEditingController _arabicNameController = TextEditingController();
  final TextEditingController _englishNameController = TextEditingController();
  final TextEditingController _percentageController = TextEditingController();

  int _itemsPerPage = 5;
  bool _justAddedTax = false;

  @override
  void dispose() {
    _arabicNameController.dispose();
    _englishNameController.dispose();
    _percentageController.dispose();
    super.dispose();
  }

  void _incrementPercentage() {
    final currentValue = double.tryParse(_percentageController.text) ?? 0;
    _percentageController.text = (currentValue + 0.1).toStringAsFixed(1);
  }

  void _decrementPercentage() {
    final currentValue = double.tryParse(_percentageController.text) ?? 0;
    if (currentValue > 0) {
      _percentageController.text = (currentValue - 0.1).toStringAsFixed(1);
    }
  }

  void _handleAddTax(BuildContext context) {
    final loc = LocalizationProvider.localizationsOf(context);
    final lang = di.sl<LocalizationService>().currentLanguageCode;
    final percentage = double.tryParse(_percentageController.text.trim());
    final nameEn = _englishNameController.text.trim();
    final nameAr = _arabicNameController.text.trim();

    if (nameEn.isEmpty || nameAr.isEmpty || percentage == null) {
      context.showErrorToast(
        loc.pleaseEnterArabicNameEnglishNameAndPercentage,
      );
      return;
    }

    setState(() {
      _justAddedTax = true;
    });

    context.read<TaxSettingsCubit>().createTaxSetting(
      lang: lang,
      nameEn: nameEn,
      nameAr: nameAr,
      percentage: percentage,
      isActive: true,
      perPage: _itemsPerPage,
    );

    // Clear fields after adding
    setState(() {
      _arabicNameController.clear();
      _englishNameController.clear();
      _percentageController.clear();
    });
  }

  void _handleSearch(BuildContext context) {
    final lang = di.sl<LocalizationService>().currentLanguageCode;
    context.read<TaxSettingsCubit>().loadTaxSettings(
      lang: lang,
      page: 1,
      perPage: _itemsPerPage,
    );
  }

  void _handleReset(BuildContext context) {
    final lang = di.sl<LocalizationService>().currentLanguageCode;
    setState(() {
      _arabicNameController.clear();
      _englishNameController.clear();
      _percentageController.clear();
    });

    context.read<TaxSettingsCubit>().loadTaxSettings(
      lang: lang,
      page: 1,
      perPage: _itemsPerPage,
    );
  }

  void _handleSelectTax(BuildContext context, TaxSetting tax) {
    final loc = LocalizationProvider.localizationsOf(context);
    final lang = di.sl<LocalizationService>().currentLanguageCode;
    showModalBottomSheet<void>(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
      ),
      builder: (ctx) {
        return SafeArea(
          child: Padding(
            padding: EdgeInsets.all(16.w),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  tax.name,
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    color: context.appThemeColors.textPrimary,
                  ),
                ),
                SizedBox(height: 8.h),
                Text(
                  '+${tax.percentage.toStringAsFixed(1)}%',
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: context.appThemeColors.textSecondary,
                  ),
                ),
                SizedBox(height: 16.h),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          Navigator.of(ctx).pop();
                        },
                        child: Text(loc.close),
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: PrimaryButton(
                        title: loc.delete,
                        backgroundColor: AppColors.error,
                        onPressed: () {
                          Navigator.of(ctx).pop();
                          context.read<TaxSettingsCubit>().deleteTaxSetting(
                            id: tax.id,
                            lang: lang,
                            page: 1,
                            perPage: _itemsPerPage,
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final lang = di.sl<LocalizationService>().currentLanguageCode;
    return BlocProvider(
      create: (_) =>
          di.sl<TaxSettingsCubit>()
            ..loadTaxSettings(lang: lang, page: 1, perPage: _itemsPerPage),
      child: Scaffold(
        backgroundColor: context.appThemeColors.background,
        appBar: AppBar(
          leading: IconButton(
            icon: Icon(Icons.arrow_back, color: context.appThemeColors.textPrimary),
            onPressed: () => Navigator.of(context).pop(),
          ),
          title: Text(LocalizationProvider.localizationsOf(context).taxSetting),
          centerTitle: true,
        ),
        body: BlocConsumer<TaxSettingsCubit, TaxSettingsState>(
          listener: (context, state) {
            if (state is TaxSettingsError) {
              context.showErrorToast(state.message);
              setState(() {
                _justAddedTax = false;
              });
            } else if (state is TaxSettingsSuccess) {
              if (_justAddedTax) {
                final loc = LocalizationProvider.localizationsOf(context);
                context.showSuccessToast(loc.taxAddedSuccessfully);
                setState(() {
                  _justAddedTax = false;
                });
              }
            }
          },
          builder: (context, state) {
            final isLoading = state is TaxSettingsLoading;
            List<TaxSetting> taxes = [];
            if (state is TaxSettingsSuccess) {
              taxes = state.taxes;
            }

            return SingleChildScrollView(
              padding: EdgeInsets.all(8.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    LocalizationProvider.localizationsOf(context).taxSettingsSubtitle,
                    style: TextStyle(
                      color: context.appThemeColors.textSecondary,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  SizedBox(height: 24.h),
                  AddNewTaxSectionWidget(
                    arabicNameController: _arabicNameController,
                    englishNameController: _englishNameController,
                    percentageController: _percentageController,
                    onPercentageIncrement: _incrementPercentage,
                    onPercentageDecrement: _decrementPercentage,
                  ),
                  SizedBox(height: 16.h),
                  Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: PrimaryButton(
                          title: LocalizationProvider.localizationsOf(context).addNewTax,
                          onPressed: isLoading
                              ? null
                              : () => _handleAddTax(context),
                          leadingIcon: Icons.add_box_outlined,
                          height: 52.h,
                        ),
                      ),
                      // SizedBox(width: 12.w),
                      // Expanded(
                      //   child: OutlinedButton(
                      //     onPressed: isLoading
                      //         ? null
                      //         : () => _handleReset(context),
                      //     style: OutlinedButton.styleFrom(
                      //       padding: EdgeInsets.symmetric(vertical: 16.h),
                      //       side: BorderSide(
                      //         color: AppColors.primary,
                      //         width: 1.5,
                      //       ),
                      //       shape: RoundedRectangleBorder(
                      //         borderRadius: BorderRadius.circular(14.r),
                      //       ),
                      //       backgroundColor: context.appThemeColors.surfaceVariant,
                      //     ),
                      //     child: Row(
                      //       mainAxisAlignment: MainAxisAlignment.center,
                      //       children: [
                      //         Icon(
                      //           Icons.refresh,
                      //           color: AppColors.primary,
                      //           size: 20.sp,
                      //         ),
                      //         SizedBox(width: 6.w),
                      //         Text(
                      //           AppTexts.reset,
                      //           style: TextStyle(
                      //             color: AppColors.primary,
                      //             fontSize: 14.sp,
                      //             fontWeight: FontWeight.w600,
                      //           ),
                      //         ),
                      //       ],
                      //     ),
                      //   ),
                      // ),
                    ],
                  ),
                  SizedBox(height: 24.h),
                  if (isLoading)
                    Center(
                      child: Padding(
                        padding: EdgeInsets.symmetric(vertical: 32.h),
                        child: CircularProgressIndicator(
                          color: AppColors.secondary,
                        ),
                      ),
                    )
                  else if (taxes.isEmpty)
                    Center(
                      child: Padding(
                        padding: EdgeInsets.symmetric(vertical: 32.h),
                        child: Builder(
                          builder: (ctx) {
                            final loc =
                                LocalizationProvider.localizationsOf(ctx);
                            return Text(
                              loc.noTaxSettingsFound,
                              style: TextStyle(
                                color: context.appThemeColors.textSecondary,
                                fontSize: 14.sp,
                              ),
                            );
                          },
                        ),
                      ),
                    )
                  else
                    TaxListTableWidget(
                      taxes: taxes
                          .map(
                            (e) =>
                                TaxItem(name: e.name, percentage: e.percentage),
                          )
                          .toList(),
                      onSelect: (index) {
                        if (index >= 0 && index < taxes.length) {
                          _handleSelectTax(context, taxes[index]);
                        }
                      },
                    ),
                  SizedBox(height: 24.h),
                  PaginationWidget(
                    selectedItemsPerPage: _itemsPerPage,
                    onItemsPerPageChanged: (count) {
                      final lang =
                          di.sl<LocalizationService>().currentLanguageCode;
                      setState(() {
                        _itemsPerPage = count;
                      });
                      context.read<TaxSettingsCubit>().loadTaxSettings(
                        lang: lang,
                        page: 1,
                        perPage: _itemsPerPage,
                      );
                    },
                  ),
                  SizedBox(height: 24.h),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

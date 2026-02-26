import 'dart:ui';

import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constant/app_colors.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';
import '../../../../core/di/inject.dart' as di;
import '../../../../core/localization/app_localizations.dart';
import '../../../../core/shared/widgets/app_text_field.dart';
import '../../../../core/shared/widgets/primary_button.dart';
import '../../../../core/localization/localization_provider.dart';
import '../../../../core/localization/localization_service.dart';
import '../../../../core/routing/app_routes.dart';
import '../../../../core/utils/toast_utils.dart';
import '../models/create_invoice_product_item_model.dart';
import '../models/create_invoice_request_model.dart';
import '../cubit/create_invoice_cubit.dart';
import '../../../../features/home/settings/invoice_settings/cubit/invoice_settings_cubit.dart';
import '../../../../features/home/clients/models/api_client_model.dart';
import '../../../../features/home/clients/cubit/clients_cubit.dart';
import '../../clients/ui/quick_add_client_screen.dart';
import '../../products/models/product_model.dart';
import '../../products/repository/products_repository.dart';
import '../../products/ui/quick_create_product_screen.dart';
import '../../settings/payment_terms/models/payment_term_model.dart';
import '../../settings/payment_terms/repository/payment_terms_repository.dart';
import 'widgets/client_dropdown_content_widget.dart';
import 'widgets/date_field_widget.dart';
import 'widgets/section_title_widget.dart';

class CreateInvoiceScreen extends StatefulWidget {
  const CreateInvoiceScreen({super.key});

  @override
  State<CreateInvoiceScreen> createState() => _CreateInvoiceScreenState();
}

class _CreateInvoiceScreenState extends State<CreateInvoiceScreen> {
  final _formKey = GlobalKey<FormState>();
  final _clientDropdownKey = GlobalKey();
  final _descriptionController = TextEditingController();
  final _termsConditionsController = TextEditingController();
  final _notesController = TextEditingController();

  int? _selectedClientId;
  ApiClientModel? _selectedClient;
  OverlayEntry? _clientDropdownOverlay;
  DateTime? _issueDate;
  DateTime? _dueDate;
  int? _paymentTermId;
  final String _type = 'new';

  final List<CreateInvoiceProductItemModel> _products = [];

  List<ProductModel> _allProducts = [];
  bool _loadingProducts = false;

  List<PaymentTerm> _paymentTerms = [];
  PaymentTerm? _selectedPaymentTerm;
  bool _loadingPaymentTerms = false;

  bool _isLoadingSettings = true;
  bool _hasInvoiceSettings = true;
  String? _defaultTermsConditions;
  String? _defaultNotes;
  int _defaultNumberOfDays = 30;

  @override
  void initState() {
    super.initState();
    _loadInvoiceSettings();
    _loadProducts();
    _loadPaymentTerms();
  }

  Future<void> _loadPaymentTerms() async {
    setState(() => _loadingPaymentTerms = true);
    try {
      final repo = di.sl<PaymentTermsRepository>();
      final response = await repo.getPaymentTerms(
        perPage: 20,
        page: 1,
        isActive: 1,
      );
      if (mounted) {
        setState(() {
          _paymentTerms = response.data;
          _loadingPaymentTerms = false;
        });
      }
    } catch (_) {
      if (mounted) setState(() => _loadingPaymentTerms = false);
    }
  }

  Future<void> _loadProducts() async {
    setState(() => _loadingProducts = true);
    try {
      final repo = di.sl<ProductsRepository>();
      final lang = di.sl<LocalizationService>().currentLanguageCode;
      final response = await repo.getProducts(
        lang: lang,
        perPage: 20,
        isActive: 1,
      );
      if (mounted) {
        setState(() {
          _allProducts = response.data;
          _loadingProducts = false;
        });
      }
    } catch (_) {
      if (mounted) setState(() => _loadingProducts = false);
    }
  }

  Future<void> _loadInvoiceSettings() async {
    final settingsCubit = di.sl<InvoiceSettingsCubit>();
    await settingsCubit.loadInvoiceSettings();

    final state = settingsCubit.state;
    if (state is InvoiceSettingsSuccess) {
      setState(() {
        _hasInvoiceSettings = true;
        _defaultTermsConditions = state.settings.termsConditions;
        _defaultNotes = state.settings.notes;
        _defaultNumberOfDays = state.settings.numberOfDays;
        _termsConditionsController.text = _defaultTermsConditions ?? '';
        _notesController.text = _defaultNotes ?? '';

        _issueDate = DateTime.now();
        _dueDate = _issueDate?.add(Duration(days: _defaultNumberOfDays));

        _isLoadingSettings = false;
      });
    } else {
      setState(() {
        _hasInvoiceSettings = false;
        _issueDate = DateTime.now();
        _dueDate = _issueDate?.add(const Duration(days: 30));
        _isLoadingSettings = false;
      });
    }
  }

  @override
  void dispose() {
    _descriptionController.dispose();
    _termsConditionsController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  String _formatDate(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }

  Future<void> _selectDate(BuildContext context, bool isIssueDate) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: isIssueDate
          ? (_issueDate ?? DateTime.now())
          : (_dueDate ?? DateTime.now()),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        if (isIssueDate) {
          _issueDate = picked;
          if (_dueDate == null || _dueDate!.isBefore(picked)) {
            _dueDate = picked.add(Duration(days: _defaultNumberOfDays));
          }
        } else {
          _dueDate = picked;
        }
      });
    }
  }

  void _addProduct() {
    setState(() {
      _products.add(
        CreateInvoiceProductItemModel(
          productId: 0,
          quantity: 1,
          taxSettingId: 0,
          discount: 0,
          discountType: 'percentage',
        ),
      );
    });
  }

  void _updateProductAt(int index, CreateInvoiceProductItemModel newItem) {
    if (index < 0 || index >= _products.length) return;
    setState(() => _products[index] = newItem);
  }

  ProductModel? _getProductById(int productId) {
    if (productId == 0) return null;
    try {
      return _allProducts.firstWhere((p) => p.id == productId);
    } catch (_) {
      return null;
    }
  }

  void _showProductPicker(BuildContext context, int index) {
    final item = _products[index];
    final loc = LocalizationProvider.localizationsOf(context);
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (ctx) => Container(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(ctx).size.height * 0.6,
        ),
        decoration: BoxDecoration(
          color: context.appThemeColors.surface,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(height: 12.h),
            Container(
              width: 40.w,
              height: 4.h,
              decoration: BoxDecoration(
                color: context.appThemeColors.border.withOpacity(0.5),
                borderRadius: BorderRadius.circular(2.r),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(16.w),
              child: Text(
                loc.products,
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w700,
                  color: context.appThemeColors.textPrimary,
                ),
              ),
            ),
            Flexible(
              child: _loadingProducts
                  ? Center(
                      child: CircularProgressIndicator(
                        color: AppColors.primary,
                      ),
                    )
                  : ListView.builder(
                      shrinkWrap: true,
                      itemCount: _allProducts.length,
                      itemBuilder: (ctx, i) {
                        final p = _allProducts[i];
                        final isSelected = item.productId == p.id;
                        return ListTile(
                          title: Text(
                            p.name,
                            style: TextStyle(
                              fontWeight: isSelected
                                  ? FontWeight.w700
                                  : FontWeight.w500,
                              color: context.appThemeColors.textPrimary,
                            ),
                          ),
                          subtitle: Text(
                            '${loc.unitPrice}: ${p.unitPrice}',
                            style: TextStyle(
                              fontSize: 12.sp,
                              color: context.appThemeColors.textSecondary,
                            ),
                          ),
                          trailing: isSelected
                              ? Icon(
                                  Icons.check_circle,
                                  color: AppColors.primary,
                                  size: 22.sp,
                                )
                              : null,
                          onTap: () {
                            _updateProductAt(
                              index,
                              item.copyWith(productId: p.id, taxSettingId: 0),
                            );
                            Navigator.of(ctx).pop();
                          },
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  void _removeProduct(int index) {
    setState(() {
      _products.removeAt(index);
    });
  }

  Widget _buildQuantityField(
    BuildContext context,
    AppLocalizations loc,
    AppThemeColors c,
    CreateInvoiceProductItemModel item,
    int index,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: EdgeInsets.all(4.w),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppColors.primary.withOpacity(0.15),
                    AppColors.primary.withOpacity(0.08),
                  ],
                ),
                borderRadius: BorderRadius.circular(6.r),
              ),
              child: Icon(
                Icons.format_list_numbered_rounded,
                size: 12.sp,
                color: AppColors.primary,
              ),
            ),
            SizedBox(width: 6.w),
            Text(
              loc.qty,
              style: TextStyle(
                color: c.textSecondary.withOpacity(0.95),
                fontSize: 11.sp,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.4,
              ),
            ),
          ],
        ),
        SizedBox(height: 10.h),
        Row(
          children: [
            Flexible(
              child: Bounce(
                onTap: () {
                  final q = item.quantity;
                  if (q > 1)
                    _updateProductAt(index, item.copyWith(quantity: q - 1));
                },
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 6.w,
                    vertical: 10.h,
                  ),
                  decoration: BoxDecoration(
                    color: c.surface.withOpacity(0.8),
                    borderRadius: BorderRadius.circular(14.r),
                    border: Border.all(color: c.border.withOpacity(0.25)),
                  ),
                  child: Icon(Icons.remove, size: 18.sp, color: c.textPrimary),
                ),
              ),
            ),
            SizedBox(width: 6.w),
            Expanded(
              child: TextFormField(
                key: ValueKey('qty-$index-${item.quantity}'),
                initialValue: item.quantity.toString(),
                keyboardType: TextInputType.number,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: c.textPrimary,
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w700,
                ),
                decoration: InputDecoration(
                  isDense: true,
                  contentPadding: EdgeInsets.symmetric(
                    vertical: 12.h,
                    horizontal: 4.w,
                  ),
                  filled: true,
                  fillColor: c.surface.withOpacity(0.7),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14.r),
                    borderSide: BorderSide(color: c.border.withOpacity(0.25)),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14.r),
                    borderSide: BorderSide(color: c.border.withOpacity(0.25)),
                  ),
                ),
                onChanged: (v) {
                  final q = int.tryParse(v) ?? 1;
                  _updateProductAt(
                    index,
                    item.copyWith(quantity: q < 1 ? 1 : q),
                  );
                },
              ),
            ),
            SizedBox(width: 6.w),
            Flexible(
              child: Bounce(
                onTap: () {
                  _updateProductAt(
                    index,
                    item.copyWith(quantity: item.quantity + 1),
                  );
                },
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 6.w,
                    vertical: 10.h,
                  ),
                  decoration: BoxDecoration(
                    color: c.surface.withOpacity(0.8),
                    borderRadius: BorderRadius.circular(14.r),
                    border: Border.all(color: c.border.withOpacity(0.25)),
                  ),
                  child: Icon(Icons.add, size: 18.sp, color: c.textPrimary),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDiscountTypeField(
    BuildContext context,
    AppLocalizations loc,
    AppThemeColors c,
    CreateInvoiceProductItemModel item,
    int index,
  ) {
    final isPercentage = (item.discountType ?? 'percentage') == 'percentage';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: EdgeInsets.all(4.w),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppColors.primary.withOpacity(0.15),
                    AppColors.primary.withOpacity(0.08),
                  ],
                ),
                borderRadius: BorderRadius.circular(6.r),
              ),
              child: Icon(
                Icons.discount_rounded,
                size: 12.sp,
                color: AppColors.primary,
              ),
            ),
            SizedBox(width: 6.w),
            Flexible(
              child: Text(
                loc.discount,
                style: TextStyle(
                  color: c.textSecondary.withOpacity(0.95),
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.4,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        SizedBox(height: 10.h),
        DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            value: isPercentage ? 'percentage' : 'fixed',
            isExpanded: true,
            borderRadius: BorderRadius.circular(14.r),
            dropdownColor: c.surface,
            items: [
              DropdownMenuItem(
                value: 'percentage',
                child: Text(
                  loc.percentage,
                  style: TextStyle(
                    color: c.textPrimary,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w600,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              DropdownMenuItem(
                value: 'fixed',
                child: Text(
                  loc.discountFixed,
                  style: TextStyle(
                    color: c.textPrimary,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w600,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
            onChanged: (v) {
              if (v != null) {
                _updateProductAt(index, item.copyWith(discountType: v));
              }
            },
          ),
        ),
      ],
    );
  }

  Widget _buildDiscountValueField(
    BuildContext context,
    AppLocalizations loc,
    AppThemeColors c,
    CreateInvoiceProductItemModel item,
    int index,
  ) {
    final discountVal = item.discount ?? 0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: EdgeInsets.all(4.w),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppColors.primary.withOpacity(0.15),
                    AppColors.primary.withOpacity(0.08),
                  ],
                ),
                borderRadius: BorderRadius.circular(6.r),
              ),
              child: Icon(
                Icons.percent_rounded,
                size: 12.sp,
                color: AppColors.primary,
              ),
            ),
            SizedBox(width: 6.w),
            Flexible(
              child: Text(
                loc.discountValue,
                style: TextStyle(
                  color: c.textSecondary.withOpacity(0.95),
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.4,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        SizedBox(height: 10.h),
        TextFormField(
          key: ValueKey(
            'discount-val-$index-${item.discount}-${item.discountType}',
          ),
          initialValue: discountVal == 0 ? '' : discountVal.toString(),
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          textAlign: TextAlign.center,
          style: TextStyle(
            color: c.textPrimary,
            fontSize: 14.sp,
            fontWeight: FontWeight.w700,
          ),
          decoration: InputDecoration(
            isDense: true,
            contentPadding: EdgeInsets.symmetric(
              horizontal: 6.w,
              vertical: 12.h,
            ),
            filled: true,
            fillColor: c.surface.withOpacity(0.7),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14.r),
              borderSide: BorderSide(color: c.border.withOpacity(0.25)),
            ),
            disabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14.r),
              borderSide: BorderSide(color: c.border.withOpacity(0.25)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14.r),
              borderSide: BorderSide(color: c.border.withOpacity(0.25)),
            ),
          ),
          onChanged: (v) {
            final parsed = double.tryParse(v.replaceAll(',', '.')) ?? 0;
            _updateProductAt(index, item.copyWith(discount: parsed));
          },
        ),
      ],
    );
  }

  double _computeLineTotal(CreateInvoiceProductItemModel item) {
    final product = _getProductById(item.productId);
    final unitPrice = product?.priceAsDouble ?? 0.0;
    final subtotal = unitPrice * item.quantity;
    final discount = item.discount ?? 0;
    final isPercentage = (item.discountType ?? 'percentage') == 'percentage';
    final total = isPercentage
        ? subtotal * (1 - discount / 100)
        : (subtotal - discount);
    return total < 0 ? 0 : total;
  }

  double get _invoiceSubtotal {
    double sum = 0;
    for (final item in _products) {
      sum += _computeLineTotal(item);
    }
    return sum;
  }

  Widget _buildTotalField(
    BuildContext context,
    AppLocalizations loc,
    AppThemeColors c,
    CreateInvoiceProductItemModel item,
    int index,
  ) {
    final total = _computeLineTotal(item);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: EdgeInsets.all(4.w),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppColors.primary.withOpacity(0.15),
                    AppColors.primary.withOpacity(0.08),
                  ],
                ),
                borderRadius: BorderRadius.circular(6.r),
              ),
              child: Icon(
                Icons.payments_rounded,
                size: 12.sp,
                color: AppColors.primary,
              ),
            ),
            SizedBox(width: 6.w),
            Text(
              loc.total,
              style: TextStyle(
                color: c.textSecondary.withOpacity(0.95),
                fontSize: 11.sp,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.4,
              ),
            ),
          ],
        ),
        SizedBox(height: 10.h),
        Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 8.h),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppColors.primary,
                AppColors.primary.withOpacity(0.9),
                AppColors.primary.withOpacity(0.75),
              ],
              stops: const [0.0, 0.6, 1.0],
            ),
            borderRadius: BorderRadius.circular(14.r),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withOpacity(0.45),
                blurRadius: 14,
                offset: const Offset(0, 6),
                spreadRadius: -2,
              ),
              BoxShadow(
                color: AppColors.primary.withOpacity(0.2),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.attach_money_rounded,
                  size: 22.sp,
                  color: AppColors.textOnPrimary.withOpacity(0.95),
                ),
                SizedBox(width: 4.w),
                Text(
                  total.toStringAsFixed(2),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppColors.textOnPrimary,
                    fontWeight: FontWeight.w900,
                    fontSize: 18.sp,
                    letterSpacing: 0.6,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildClientDropdownTrigger(
    BuildContext context,
    AppLocalizations loc,
  ) {
    final c = context.appThemeColors;
    return Bounce(
      onTap: () => _showClientDropdown(context),
      child: Container(
        key: _clientDropdownKey,
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        decoration: BoxDecoration(
          color: c.surface,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: c.border.withOpacity(0.3), width: 1),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                _selectedClient != null
                    ? _selectedClient!.clientName
                    : loc.selectClient,
                style: TextStyle(
                  color: _selectedClient != null
                      ? c.textPrimary
                      : c.textSecondary,
                  fontSize: 16.sp,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Icon(
              Icons.keyboard_arrow_down_rounded,
              color: c.textSecondary,
              size: 24.sp,
            ),
          ],
        ),
      ),
    );
  }

  void _removeClientDropdown() {
    _clientDropdownOverlay?.remove();
    _clientDropdownOverlay = null;
  }

  void _showClientDropdown(BuildContext context) {
    final clientsCubit = di.sl<ClientsCubit>();
    final lang = di.sl<LocalizationService>().currentLanguageCode;
    if (clientsCubit.state is! ClientsSuccess) {
      clientsCubit.getClients(lang: lang, perPage: 100);
    }

    final box =
        _clientDropdownKey.currentContext?.findRenderObject() as RenderBox?;
    if (box == null || !context.mounted) return;

    final overlay = Overlay.of(context);
    final loc = LocalizationProvider.localizationsOf(context);
    final c = context.appThemeColors;
    final topLeft = box.localToGlobal(Offset.zero);
    final size = box.size;
    const double dropdownMaxHeight = 320;

    _clientDropdownOverlay = OverlayEntry(
      builder: (overlayContext) => Stack(
        children: [
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: _removeClientDropdown,
          ),
          Positioned(
            left: topLeft.dx,
            top: topLeft.dy + size.height + 4,
            width: size.width,
            child: Material(
              elevation: 8,
              borderRadius: BorderRadius.circular(16.r),
              child: Container(
                constraints: BoxConstraints(maxHeight: dropdownMaxHeight),
                decoration: BoxDecoration(
                  color: c.surface,
                  borderRadius: BorderRadius.circular(16.r),
                  border: Border.all(
                    color: c.border.withOpacity(0.3),
                    width: 1,
                  ),
                ),
                child: BlocProvider.value(
                  value: clientsCubit,
                  child: BlocBuilder<ClientsCubit, ClientsState>(
                    builder: (ctx, state) {
                      if (state is ClientsLoading) {
                        return SizedBox(
                          height: dropdownMaxHeight,
                          child: Center(
                            child: CircularProgressIndicator(
                              color: AppColors.primary,
                            ),
                          ),
                        );
                      }
                      if (state is ClientsError) {
                        return Padding(
                          padding: EdgeInsets.all(24.w),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                state.message,
                                style: TextStyle(
                                  color: AppColors.error,
                                  fontSize: 14.sp,
                                ),
                              ),
                              SizedBox(height: 16.h),
                            ],
                          ),
                        );
                      }
                      if (state is ClientsSuccess) {
                        return SizedBox(
                          height: dropdownMaxHeight,
                          child: ClientDropdownContentWidget(
                            clients: state.clients,
                            searchHint: loc.search,
                            themeColors: c,
                            onSelect: (client) {
                              _removeClientDropdown();
                              if (mounted) {
                                setState(() {
                                  _selectedClient = client;
                                  _selectedClientId = client.id;
                                });
                              }
                            },
                            onClose: _removeClientDropdown,
                          ),
                        );
                      }
                      return const SizedBox.shrink();
                    },
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
    overlay.insert(_clientDropdownOverlay!);
  }

  void _submitForm(BuildContext context, {required bool saveAsDraft}) {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final loc = LocalizationProvider.localizationsOf(context);
    if (_selectedClientId == null) {
      context.showErrorToast(loc.pleaseSelectClient);
      return;
    }

    if (_issueDate == null) {
      context.showErrorToast(loc.pleaseSelectIssueDate);
      return;
    }

    if (_selectedPaymentTerm == null) {
      context.showErrorToast(loc.pleaseSelectPaymentTerm);
      return;
    }

    if (_products.isEmpty) {
      context.showErrorToast(loc.pleaseAddAtLeastOneProduct);
      return;
    }

    final request = CreateInvoiceRequestModel(
      description: _descriptionController.text.trim().isEmpty
          ? null
          : _descriptionController.text.trim(),
      clientId: _selectedClientId!,
      issueDate: _formatDate(_issueDate!),
      dueDate: _dueDate != null ? _formatDate(_dueDate!) : null,
      paymentTermId: _selectedPaymentTerm?.paymentTermsId ?? _paymentTermId,
      type: saveAsDraft ? 'draft' : 'new',
      termsConditions: _termsConditionsController.text.trim().isEmpty
          ? null
          : _termsConditionsController.text.trim(),
      notes: _notesController.text.trim().isEmpty
          ? null
          : _notesController.text.trim(),
      products: _products,
    );

    context.read<CreateInvoiceCubit>().createInvoice(request);
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => di.sl<CreateInvoiceCubit>()),
        BlocProvider(create: (context) => di.sl<InvoiceSettingsCubit>()),
      ],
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
          title: Builder(
            builder: (context) => Text(
              LocalizationProvider.localizationsOf(context).createInvoice,
              style: TextStyle(
                color: context.appThemeColors.textPrimary,
                fontSize: 18.sp,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          centerTitle: true,
        ),
        body: BlocConsumer<CreateInvoiceCubit, CreateInvoiceState>(
          listener: (context, state) {
            if (state is CreateInvoiceSuccess) {
              final loc = LocalizationProvider.localizationsOf(context);
              context.showSuccessToast(loc.invoiceCreatedSuccessfully);
              Navigator.of(context).pushReplacementNamed(
                AppRoutes.invoiceDetails,
                arguments: int.tryParse(state.invoice.id.toString()),
              );
            } else if (state is CreateInvoiceError) {
              context.showErrorToast(state.message);
            }
          },
          builder: (context, state) {
            final loc = LocalizationProvider.localizationsOf(context);
            if (_isLoadingSettings || state is CreateInvoiceLoading) {
              return Center(
                child: CircularProgressIndicator(color: AppColors.primary),
              );
            }

            if (!_hasInvoiceSettings) {
              return Center(
                child: Padding(
                  padding: EdgeInsets.all(24.w),
                  child: Container(
                    padding: EdgeInsets.all(24.w),
                    decoration: BoxDecoration(
                      color: context.appThemeColors.surface,
                      borderRadius: BorderRadius.circular(16.r),
                      border: Border.all(
                        color: context.appThemeColors.border.withOpacity(0.3),
                        width: 1,
                      ),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.settings_outlined,
                          size: 48.sp,
                          color: context.appThemeColors.textSecondary,
                        ),
                        SizedBox(height: 16.h),
                        Text(
                          loc.invoiceSettingsNotConfigured,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: context.appThemeColors.textPrimary,
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 8.h),
                        Text(
                          loc.configureInvoiceSettingsBeforeCreating,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: context.appThemeColors.textSecondary,
                            fontSize: 14.sp,
                          ),
                        ),
                        SizedBox(height: 24.h),
                        SizedBox(
                          width: double.infinity,
                          child: PrimaryButton(
                            title: loc.goToInvoiceSettings,
                            onPressed: () {
                              Navigator.of(
                                context,
                              ).pushNamed(AppRoutes.invoiceSettings);
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }

            return SingleChildScrollView(
              padding: EdgeInsets.all(16.w),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SectionTitleWidget(title: loc.client),
                    SizedBox(height: 12.h),
                    _buildClientDropdownTrigger(context, loc),
                    SizedBox(height: 24.h),
                    SectionTitleWidget(title: loc.dates),
                    SizedBox(height: 12.h),
                    Row(
                      children: [
                        Expanded(
                          child: DateFieldWidget(
                            label: loc.issueDate,
                            date: _issueDate,
                            onTap: () => _selectDate(context, true),
                            selectDateHint: loc.selectDate,
                          ),
                        ),
                        SizedBox(width: 12.w),
                        Expanded(
                          child: DateFieldWidget(
                            label: loc.dueDate,
                            date: _dueDate,
                            onTap: () => _selectDate(context, false),
                            selectDateHint: loc.selectDate,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 24.h),
                    SectionTitleWidget(title: loc.paymentTerms),
                    SizedBox(height: 12.h),
                    if (_loadingPaymentTerms)
                      Center(
                        child: Padding(
                          padding: EdgeInsets.symmetric(vertical: 16.h),
                          child: SizedBox(
                            width: 24.w,
                            height: 24.h,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                      )
                    else if (_paymentTerms.isEmpty)
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.symmetric(
                          vertical: 14.h,
                          horizontal: 16.w,
                        ),
                        decoration: BoxDecoration(
                          color: context.appThemeColors.surface,
                          borderRadius: BorderRadius.circular(16.r),
                          border: Border.all(
                            color: context.appThemeColors.border.withOpacity(
                              0.3,
                            ),
                          ),
                        ),
                        child: Text(
                          loc.noPaymentTermsFound,
                          style: TextStyle(
                            color: context.appThemeColors.textSecondary,
                            fontSize: 14.sp,
                          ),
                        ),
                      )
                    else
                      DropdownButtonFormField<PaymentTerm>(
                        value: _selectedPaymentTerm,
                        decoration: InputDecoration(
                          labelText: loc.paymentTerms,
                          labelStyle: TextStyle(
                            color: context.appThemeColors.textSecondary,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16.r),
                            borderSide: BorderSide(
                              color: context.appThemeColors.border.withOpacity(
                                0.3,
                              ),
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16.r),
                            borderSide: BorderSide(
                              color: context.appThemeColors.border.withOpacity(
                                0.3,
                              ),
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16.r),
                            borderSide: BorderSide(
                              color: AppColors.primary,
                              width: 1.5,
                            ),
                          ),
                          filled: true,
                          fillColor: context.appThemeColors.surface,
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 16.w,
                            vertical: 16.h,
                          ),
                        ),
                        dropdownColor: context.appThemeColors.surface,
                        style: TextStyle(
                          color: context.appThemeColors.textPrimary,
                          fontSize: 14.sp,
                        ),
                        items: _paymentTerms.map((term) {
                          return DropdownMenuItem<PaymentTerm>(
                            value: term,
                            child: Text(
                              '${term.paymentCondition}',
                              style: TextStyle(
                                color: context.appThemeColors.textPrimary,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          );
                        }).toList(),
                        onChanged: (value) {
                          setState(() => _selectedPaymentTerm = value);
                        },
                      ),
                    SizedBox(height: 24.h),
                    SectionTitleWidget(title: loc.description),
                    SizedBox(height: 12.h),
                    AppTextField(
                      controller: _descriptionController,
                      hint: loc.enterInvoiceDescription,
                      maxLines: 3,
                    ),
                    SizedBox(height: 24.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SectionTitleWidget(title: loc.products),
                        Flexible(
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(12.0),
                                child: PrimaryButton(
                                  title: loc.add,
                                  onPressed: _addProduct,
                                  leadingIcon: Icons.add_circle_outline_rounded,
                                ),
                              ),
                              PopupMenuButton<String>(
                                padding: EdgeInsets.zero,
                                icon: Icon(
                                  Icons.more_vert,
                                  color: context.appThemeColors.textPrimary,
                                  size: 24.sp,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12.r),
                                ),
                                onSelected: (value) {
                                  if (value == 'create_product') {
                                    Navigator.of(context).push(
                                      MaterialPageRoute(
                                        builder: (_) =>
                                            const QuickCreateProductScreen(),
                                      ),
                                    );
                                  } else if (value == 'create_client') {
                                    final clientsCubit = di.sl<ClientsCubit>();
                                    Navigator.of(context).push(
                                      MaterialPageRoute(
                                        builder: (_) => BlocProvider.value(
                                          value: clientsCubit,
                                          child: const QuickAddClientScreen(),
                                        ),
                                      ),
                                    ).then((result) {
                                      if (result == true) {
                                        clientsCubit.getClients(
                                          lang: di.sl<LocalizationService>().currentLanguageCode,
                                          forceRefresh: true,
                                        );
                                      }
                                    });
                                  }
                                },
                                itemBuilder: (context) => [
                                  PopupMenuItem<String>(
                                    value: 'create_product',
                                    child: Row(
                                      children: [
                                        Icon(
                                          Icons.add_box_rounded,
                                          size: 20.sp,
                                          color: context
                                              .appThemeColors
                                              .textPrimary,
                                        ),
                                        SizedBox(width: 12.w),
                                        Text(
                                          '${loc.create} ${loc.product}',
                                          style: TextStyle(
                                            fontSize: 14.sp,
                                            color: context
                                                .appThemeColors
                                                .textPrimary,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  PopupMenuItem<String>(
                                    value: 'create_client',
                                    child: Row(
                                      children: [
                                        Icon(
                                          Icons.person_add_rounded,
                                          size: 20.sp,
                                          color: context
                                              .appThemeColors
                                              .textPrimary,
                                        ),
                                        SizedBox(width: 12.w),
                                        Text(
                                          '${loc.create} ${loc.client}',
                                          style: TextStyle(
                                            fontSize: 14.sp,
                                            color: context
                                                .appThemeColors
                                                .textPrimary,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 12.h),
                    if (_products.isEmpty)
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.all(32.w),
                        decoration: BoxDecoration(
                          color: context.appThemeColors.surface,
                          borderRadius: BorderRadius.circular(16.r),
                          border: Border.all(
                            color: context.appThemeColors.border.withOpacity(
                              0.3,
                            ),
                            width: 1,
                          ),
                        ),
                        child: Column(
                          children: [
                            Icon(
                              Icons.inventory_2_outlined,
                              size: 48.sp,
                              color: context.appThemeColors.textSecondary
                                  .withOpacity(0.5),
                            ),
                            SizedBox(height: 12.h),
                            Text(
                              loc.noProductsAdded,
                              style: TextStyle(
                                color: context.appThemeColors.textSecondary,
                                fontSize: 14.sp,
                              ),
                            ),
                          ],
                        ),
                      )
                    else
                      Column(
                        children: List.generate(_products.length, (index) {
                          final item = _products[index];
                          final c = context.appThemeColors;
                          return Container(
                            margin: EdgeInsets.only(bottom: 20.h),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [
                                  c.surface,
                                  c.surface.withOpacity(0.98),
                                  c.surface.withOpacity(0.95),
                                ],
                                stops: const [0.0, 0.5, 1.0],
                              ),
                              borderRadius: BorderRadius.circular(24.r),
                              border: Border.all(
                                color: AppColors.primary.withOpacity(0.15),
                                width: 2,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.primary.withOpacity(0.12),
                                  blurRadius: 24,
                                  offset: const Offset(0, 8),
                                  spreadRadius: -2,
                                ),

                                BoxShadow(
                                  color: Colors.white.withOpacity(0.1),
                                  blurRadius: 4,
                                  offset: const Offset(-2, -2),
                                ),

                                BoxShadow(
                                  color: Colors.black.withOpacity(0.06),
                                  blurRadius: 16,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Stack(
                              children: [
                                Positioned(
                                  top: 0,
                                  left: 0,
                                  right: 0,
                                  child: Container(
                                    height: 3,
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        colors: [
                                          Colors.transparent,
                                          AppColors.primary.withOpacity(0.6),
                                          AppColors.primary,
                                          AppColors.primary.withOpacity(0.6),
                                          Colors.transparent,
                                        ],
                                        stops: const [0.0, 0.3, 0.5, 0.7, 1.0],
                                      ),
                                      borderRadius: BorderRadius.vertical(
                                        top: Radius.circular(24.r),
                                      ),
                                    ),
                                  ),
                                ),
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(24.r),
                                  child: BackdropFilter(
                                    filter: ImageFilter.blur(
                                      sigmaX: 12,
                                      sigmaY: 12,
                                    ),
                                    child: Container(
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          begin: Alignment.topLeft,
                                          end: Alignment.bottomRight,
                                          colors: [
                                            Colors.white.withOpacity(0.05),
                                            Colors.white.withOpacity(0.02),
                                          ],
                                        ),
                                      ),
                                      child: Padding(
                                        padding: EdgeInsets.all(12.w),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              children: [
                                                Container(
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          10.r,
                                                        ),
                                                    boxShadow: [
                                                      BoxShadow(
                                                        color: AppColors.primary
                                                            .withOpacity(0.4),
                                                        blurRadius: 12,
                                                        offset: const Offset(
                                                          0,
                                                          4,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  child: Container(
                                                    padding:
                                                        EdgeInsets.symmetric(
                                                          horizontal: 12.w,
                                                          vertical: 8.h,
                                                        ),
                                                    decoration: BoxDecoration(
                                                      gradient: LinearGradient(
                                                        begin:
                                                            Alignment.topLeft,
                                                        end: Alignment
                                                            .bottomRight,
                                                        colors: [
                                                          AppColors.primary,
                                                          AppColors.primary
                                                              .withOpacity(
                                                                0.85,
                                                              ),
                                                          AppColors.primary
                                                              .withOpacity(0.7),
                                                        ],
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            10.r,
                                                          ),
                                                    ),
                                                    child: Row(
                                                      mainAxisSize:
                                                          MainAxisSize.min,
                                                      children: [
                                                        Container(
                                                          padding:
                                                              EdgeInsets.all(
                                                                2.w,
                                                              ),
                                                          decoration:
                                                              BoxDecoration(
                                                                color: Colors
                                                                    .white
                                                                    .withOpacity(
                                                                      0.2,
                                                                    ),
                                                                shape: BoxShape
                                                                    .circle,
                                                              ),
                                                          child: Icon(
                                                            Icons
                                                                .inventory_2_rounded,
                                                            size: 14.sp,
                                                            color: AppColors
                                                                .textOnPrimary,
                                                          ),
                                                        ),
                                                        SizedBox(width: 6.w),
                                                        Text(
                                                          '#${index + 1}',
                                                          style: TextStyle(
                                                            color: AppColors
                                                                .textOnPrimary,
                                                            fontSize: 13.sp,
                                                            fontWeight:
                                                                FontWeight.w800,
                                                            letterSpacing: 0.5,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                                SizedBox(width: 14.w),
                                                Expanded(
                                                  child: Bounce(
                                                    onTap: () =>
                                                        _showProductPicker(
                                                          context,
                                                          index,
                                                        ),
                                                    child: Container(
                                                      padding:
                                                          EdgeInsets.symmetric(
                                                            horizontal: 16.w,
                                                            vertical: 16.h,
                                                          ),
                                                      decoration: BoxDecoration(
                                                        gradient: LinearGradient(
                                                          colors: [
                                                            c.surface
                                                                .withOpacity(
                                                                  0.9,
                                                                ),
                                                            c.surface
                                                                .withOpacity(
                                                                  0.7,
                                                                ),
                                                          ],
                                                        ),
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              16.r,
                                                            ),
                                                        border: Border.all(
                                                          color: c.border
                                                              .withOpacity(
                                                                0.15,
                                                              ),
                                                          width: 1.5,
                                                        ),
                                                        boxShadow: [
                                                          BoxShadow(
                                                            color: Colors.black
                                                                .withOpacity(
                                                                  0.03,
                                                                ),
                                                            blurRadius: 8,
                                                            offset:
                                                                const Offset(
                                                                  0,
                                                                  2,
                                                                ),
                                                          ),
                                                        ],
                                                      ),
                                                      child: Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceBetween,
                                                        children: [
                                                          Expanded(
                                                            child: Text(
                                                              _getProductById(
                                                                    item.productId,
                                                                  )?.name ??
                                                                  loc.select,
                                                              style: TextStyle(
                                                                color:
                                                                    _getProductById(
                                                                          item.productId,
                                                                        ) !=
                                                                        null
                                                                    ? c.textPrimary
                                                                    : c.textSecondary,
                                                                fontSize: 14.sp,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                              ),
                                                              overflow:
                                                                  TextOverflow
                                                                      .ellipsis,
                                                            ),
                                                          ),
                                                          Container(
                                                            padding:
                                                                EdgeInsets.all(
                                                                  6.w,
                                                                ),
                                                            decoration: BoxDecoration(
                                                              gradient: LinearGradient(
                                                                colors: [
                                                                  AppColors
                                                                      .primary
                                                                      .withOpacity(
                                                                        0.15,
                                                                      ),
                                                                  AppColors
                                                                      .primary
                                                                      .withOpacity(
                                                                        0.1,
                                                                      ),
                                                                ],
                                                              ),
                                                              borderRadius:
                                                                  BorderRadius.circular(
                                                                    8.r,
                                                                  ),
                                                            ),
                                                            child: Icon(
                                                              Icons
                                                                  .keyboard_arrow_down_rounded,
                                                              size: 20.sp,
                                                              color: AppColors
                                                                  .primary,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                SizedBox(width: 6.w),
                                                Bounce(
                                                  onTap: () =>
                                                      _removeProduct(index),
                                                  child: Container(
                                                    padding: EdgeInsets.all(
                                                      12.w,
                                                    ),
                                                    decoration: BoxDecoration(
                                                      gradient: LinearGradient(
                                                        colors: [
                                                          AppColors.error
                                                              .withOpacity(
                                                                0.12,
                                                              ),
                                                          AppColors.error
                                                              .withOpacity(
                                                                0.08,
                                                              ),
                                                        ],
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            14.r,
                                                          ),
                                                      border: Border.all(
                                                        color: AppColors.error
                                                            .withOpacity(0.25),
                                                        width: 1.5,
                                                      ),
                                                      boxShadow: [
                                                        BoxShadow(
                                                          color: AppColors.error
                                                              .withOpacity(
                                                                0.15,
                                                              ),
                                                          blurRadius: 8,
                                                          offset: const Offset(
                                                            0,
                                                            2,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                    child: Icon(
                                                      Icons
                                                          .delete_outline_rounded,
                                                      color: AppColors.error,
                                                      size: 20.sp,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            SizedBox(height: 16.h),
                                            Container(
                                              height: 2,
                                              decoration: BoxDecoration(
                                                gradient: LinearGradient(
                                                  colors: [
                                                    Colors.transparent,
                                                    AppColors.primary
                                                        .withOpacity(0.2),
                                                    AppColors.primary
                                                        .withOpacity(0.4),
                                                    AppColors.primary
                                                        .withOpacity(0.2),
                                                    Colors.transparent,
                                                  ],
                                                  stops: const [
                                                    0.0,
                                                    0.25,
                                                    0.5,
                                                    0.75,
                                                    1.0,
                                                  ],
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(2.r),
                                              ),
                                            ),
                                            SizedBox(height: 16.h),
                                            Row(
                                              children: [
                                                Expanded(
                                                  child: _buildQuantityField(
                                                    context,
                                                    loc,
                                                    c,
                                                    item,
                                                    index,
                                                  ),
                                                ),
                                                SizedBox(width: 4.w),
                                                Expanded(
                                                  child:
                                                      _buildDiscountTypeField(
                                                        context,
                                                        loc,
                                                        c,
                                                        item,
                                                        index,
                                                      ),
                                                ),
                                                SizedBox(width: 4.w),
                                                Expanded(
                                                  child:
                                                      _buildDiscountValueField(
                                                        context,
                                                        loc,
                                                        c,
                                                        item,
                                                        index,
                                                      ),
                                                ),
                                                SizedBox(width: 4.w),
                                                Expanded(
                                                  child: _buildTotalField(
                                                    context,
                                                    loc,
                                                    c,
                                                    item,
                                                    index,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        }),
                      ),
                    SizedBox(height: 24.h),
                    SectionTitleWidget(title: loc.termsAndConditions),
                    SizedBox(height: 12.h),
                    AppTextField(
                      controller: _termsConditionsController,
                      hint: loc.enterTermsAndConditions,
                      maxLines: 4,
                    ),
                    SizedBox(height: 24.h),
                    SectionTitleWidget(title: loc.notes),
                    SizedBox(height: 12.h),
                    AppTextField(
                      controller: _notesController,
                      hint: loc.enterNotes,
                      maxLines: 3,
                    ),
                    SizedBox(height: 32.h),

                    Container(
                      decoration: BoxDecoration(
                        color: context.appThemeColors.surface,
                        borderRadius: BorderRadius.circular(16.r),
                        border: Border.all(
                          color: context.appThemeColors.border.withOpacity(0.3),
                          width: 1,
                        ),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            flex: 3,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                PrimaryButton(
                                  title: loc.create,
                                  onPressed: () =>
                                      _submitForm(context, saveAsDraft: false),
                                  height: 48.h,
                                ),
                                SizedBox(height: 8.h),
                                PrimaryButton(
                                  title: loc.draft,
                                  onPressed: () =>
                                      _submitForm(context, saveAsDraft: true),
                                  height: 48.h,
                                  backgroundColor:
                                      context.appThemeColors.surface,
                                  foregroundColor:
                                      context.appThemeColors.textPrimary,
                                ),
                              ],
                            ),
                          ),
                          SizedBox(width: 12.w),
                          Expanded(
                            flex: 4,
                            child: Container(
                              padding: EdgeInsets.all(16.w),
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [
                                    Color(0xFF1239D8),
                                    Color(0xFF275BFF),
                                  ],
                                  begin: Alignment.centerLeft,
                                  end: Alignment.centerRight,
                                ),
                                borderRadius: BorderRadius.circular(16.r),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    loc.invoiceDetails,
                                    style: TextStyle(
                                      color: Colors.white.withOpacity(0.9),
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  SizedBox(height: 12.h),
                                  Text(
                                    '${_invoiceSubtotal.toStringAsFixed(2)} ${loc.sar}',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 20.sp,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  SizedBox(height: 4.h),
                                  Text(
                                    loc.totalAmount,
                                    style: TextStyle(
                                      color: Colors.white.withOpacity(0.8),
                                      fontSize: 13.sp,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 32.h),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

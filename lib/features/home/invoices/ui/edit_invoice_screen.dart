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
import '../../../../core/utils/toast_utils.dart';
import '../../clients/cubit/clients_cubit.dart';
import '../../clients/ui/quick_add_client_screen.dart';
import '../../products/models/product_model.dart';
import '../../products/repository/products_repository.dart';
import '../../products/ui/quick_create_product_screen.dart';
import '../../settings/invoice_settings/repository/invoice_settings_repository.dart';
import '../../settings/payment_terms/models/payment_term_model.dart';
import '../../settings/payment_terms/repository/payment_terms_repository.dart';
import '../cubit/invoice_details_cubit.dart';
import '../models/edit_invoice_product_item_model.dart';
import '../models/invoice_details_model.dart';
import '../models/invoice_model.dart';
import 'widgets/date_field_widget.dart';
import 'widgets/section_title_widget.dart';

class EditInvoiceScreen extends StatefulWidget {
  final int invoiceId;

  const EditInvoiceScreen({super.key, required this.invoiceId});

  @override
  State<EditInvoiceScreen> createState() => _EditInvoiceScreenState();
}

class _EditInvoiceScreenState extends State<EditInvoiceScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _referenceController;
  late final TextEditingController _descriptionController;
  late final TextEditingController _termsConditionsController;
  late final TextEditingController _notesController;

  bool _formPopulated = false;
  bool _isLoadingSettings = true;
  bool _isLoadingPaymentTerms = true;
  bool _referenceCanChange = false;
  List<PaymentTerm> _paymentTerms = [];
  PaymentTerm? _selectedPaymentTerm;
  String? _selectedStatus;
  String? _selectedType;
  DateTime? _issueDate;
  DateTime? _dueDate;

  List<EditInvoiceProductItemModel> _products = [];
  List<ProductModel> _allProducts = [];
  bool _loadingProducts = false;

  final InvoiceSettingsRepository _settingsRepository =
      di.sl<InvoiceSettingsRepository>();
  final PaymentTermsRepository _paymentTermsRepository =
      di.sl<PaymentTermsRepository>();

  @override
  void initState() {
    super.initState();
    _referenceController = TextEditingController();
    _descriptionController = TextEditingController();
    _termsConditionsController = TextEditingController();
    _notesController = TextEditingController();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.read<InvoiceDetailsCubit>().getInvoiceDetails(widget.invoiceId);
    });
    _loadProducts();
    _loadData();
  }

  @override
  void dispose() {
    _referenceController.dispose();
    _descriptionController.dispose();
    _termsConditionsController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _loadData() async {
    await Future.wait([_loadInvoiceSettings(), _loadPaymentTerms()]);
  }

  Future<void> _loadInvoiceSettings() async {
    try {
      final settings = await _settingsRepository.getInvoiceSettings();
      if (mounted) {
        setState(() {
          _referenceCanChange = settings.referenceCanChange;
          _isLoadingSettings = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _referenceCanChange = false;
          _isLoadingSettings = false;
        });
      }
    }
  }

  Future<void> _loadPaymentTerms() async {
    try {
      final response = await _paymentTermsRepository.getPaymentTerms();
      if (mounted) {
        setState(() {
          _paymentTerms = response.data.where((term) => term.isActive).toList();
          _isLoadingPaymentTerms = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isLoadingPaymentTerms = false);
      }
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

  void _populateFromInvoice(InvoiceDetailsModel invoice) {
    if (_formPopulated) return;
    _formPopulated = true;
    _referenceController.text = invoice.reference;
    _descriptionController.text = invoice.description ?? '';
    _termsConditionsController.text = invoice.termsConditions ?? '';
    _notesController.text = invoice.notes ?? '';
    _issueDate = invoice.issueDate;
    _dueDate = invoice.dueDate;
    _selectedType = invoice.type;
    _selectedStatus = _statusToApiString(invoice.status);
    _products = invoice.productItems
        .map(EditInvoiceProductItemModel.fromInvoiceProductItem)
        .toList();
    if (_paymentTerms.isNotEmpty && invoice.paymentTermId != null) {
      try {
        _selectedPaymentTerm = _paymentTerms.firstWhere(
          (term) => term.paymentTermsId == invoice.paymentTermId,
        );
      } catch (_) {
        _selectedPaymentTerm = null;
      }
    }
    setState(() {});
  }

  String _statusToApiString(InvoiceStatus status) {
    switch (status) {
      case InvoiceStatus.paid:
        return 'paid';
      case InvoiceStatus.pending:
        return 'pending';
      case InvoiceStatus.draft:
        return 'draft';
      case InvoiceStatus.cancelled:
        return 'cancelled';
    }
  }

  String _statusToDisplayString(String apiStatus, AppLocalizations loc) {
    switch (apiStatus) {
      case 'paid':
        return loc.paidStatus;
      case 'pending':
        return loc.pendingStatus;
      case 'draft':
        return loc.draftStatus;
      case 'cancelled':
        return loc.cancelledStatus;
      case 'partially':
        return loc.partiallyStatus;
      default:
        return apiStatus;
    }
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
    if (picked != null && mounted) {
      setState(() {
        if (isIssueDate) {
          _issueDate = picked;
          if (_dueDate == null || _dueDate!.isBefore(picked)) {
            _dueDate = picked.add(const Duration(days: 30));
          }
        } else {
          _dueDate = picked;
        }
      });
    }
  }

  String _formatDate(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }

  void _addProduct() {
    setState(() {
      _products.add(EditInvoiceProductItemModel(
        productId: 0,
        quantity: 1,
        unitPrice: 0,
        discount: 0,
        discountType: 'percentage',
      ));
    });
  }

  void _updateProductAt(int index, EditInvoiceProductItemModel newItem) {
    if (index < 0 || index >= _products.length) return;
    setState(() => _products[index] = newItem);
  }

  void _removeProduct(int index) {
    setState(() => _products.removeAt(index));
  }

  ProductModel? _getProductById(int productId) {
    if (productId == 0) return null;
    try {
      return _allProducts.firstWhere((p) => p.id == productId);
    } catch (_) {
      return null;
    }
  }

  String _productDisplayName(EditInvoiceProductItemModel item, AppLocalizations loc) {
    final product = _getProductById(item.productId);
    if (product != null) return product.name;
    final isArabic = di.sl<LocalizationService>().currentLanguageCode == 'ar';
    if (isArabic && (item.productNameAr ?? '').isNotEmpty) return item.productNameAr!;
    if ((item.productNameEn ?? '').isNotEmpty) return item.productNameEn!;
    return loc.pleaseSelect;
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
                  ? Center(child: CircularProgressIndicator(color: AppColors.primary))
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
                              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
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
                              ? Icon(Icons.check_circle, color: AppColors.primary, size: 22.sp)
                              : null,
                          onTap: () {
                            _updateProductAt(
                              index,
                              item.copyWith(
                                productId: p.id,
                                unitPrice: p.priceAsDouble,
                              ),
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

  double _computeLineTotal(EditInvoiceProductItemModel item) {
    final unitPrice = item.unitPrice;
    final subtotal = unitPrice * item.quantity;
    final isPercentage = item.discountType == 'percentage';
    final total = isPercentage
        ? subtotal * (1 - item.discount / 100)
        : (subtotal - item.discount);
    return total < 0 ? 0 : total;
  }

  double get _invoiceSubtotal {
    double sum = 0;
    for (final item in _products) {
      sum += _computeLineTotal(item);
    }
    return sum;
  }

  void _submitForm() {
    if (!_formKey.currentState!.validate()) return;
    final loc = LocalizationProvider.localizationsOf(context);
    if (_products.isEmpty) {
      context.showErrorToast(loc.pleaseAddAtLeastOneProduct);
      return;
    }
    final hasUnselected = _products.any((p) => p.productId == 0);
    if (hasUnselected) {
      context.showErrorToast(loc.pleaseSelect);
      return;
    }
    final data = <String, dynamic>{};
    if (_referenceCanChange && _referenceController.text.trim().isNotEmpty) {
      data['reference'] = _referenceController.text.trim();
    }
    if (_descriptionController.text.trim().isNotEmpty) {
      data['description'] = _descriptionController.text.trim();
    }
    if (_issueDate != null) {
      data['issue_date'] = _formatDate(_issueDate!);
    }
    if (_dueDate != null) {
      data['due_date'] = _formatDate(_dueDate!);
    }
    if (_selectedPaymentTerm != null) {
      data['payment_term_id'] = _selectedPaymentTerm!.paymentTermsId;
    }
    if (_selectedStatus != null) {
      data['status'] = _selectedStatus;
    }
    if (_selectedType != null) {
      data['type'] = _selectedType;
    }
    if (_termsConditionsController.text.trim().isNotEmpty) {
      data['terms_conditions'] = _termsConditionsController.text.trim();
    }
    if (_notesController.text.trim().isNotEmpty) {
      data['notes'] = _notesController.text.trim();
    }
    data['invoice_product_items'] =
        _products.map((e) => e.toApiJson()).toList();
    context.read<InvoiceDetailsCubit>().updateInvoice(
          invoiceId: widget.invoiceId,
          data: data,
        );
  }

  Widget _buildQuantityField(
    BuildContext context,
    AppLocalizations loc,
    AppThemeColors c,
    EditInvoiceProductItemModel item,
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
              child: Icon(Icons.format_list_numbered_rounded, size: 12.sp, color: AppColors.primary),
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
                  if (item.quantity > 1) {
                    _updateProductAt(index, item.copyWith(quantity: item.quantity - 1));
                  }
                },
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 10.h),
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
                style: TextStyle(color: c.textPrimary, fontSize: 15.sp, fontWeight: FontWeight.w700),
                decoration: InputDecoration(
                  isDense: true,
                  contentPadding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 4.w),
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
                  _updateProductAt(index, item.copyWith(quantity: q < 1 ? 1 : q));
                },
              ),
            ),
            SizedBox(width: 6.w),
            Flexible(
              child: Bounce(
                onTap: () {
                  _updateProductAt(index, item.copyWith(quantity: item.quantity + 1));
                },
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 10.h),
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
    EditInvoiceProductItemModel item,
    int index,
  ) {
    final isPercentage = item.discountType == 'percentage';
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
              child: Icon(Icons.discount_rounded, size: 12.sp, color: AppColors.primary),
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
                child: Text(loc.percentage, style: TextStyle(color: c.textPrimary, fontSize: 12.sp, fontWeight: FontWeight.w600), overflow: TextOverflow.ellipsis),
              ),
              DropdownMenuItem(
                value: 'fixed',
                child: Text(loc.discountFixed, style: TextStyle(color: c.textPrimary, fontSize: 12.sp, fontWeight: FontWeight.w600), overflow: TextOverflow.ellipsis),
              ),
            ],
            onChanged: (v) {
              if (v != null) _updateProductAt(index, item.copyWith(discountType: v));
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
    EditInvoiceProductItemModel item,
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
              child: Icon(Icons.percent_rounded, size: 12.sp, color: AppColors.primary),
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
          key: ValueKey('discount-val-$index-${item.discount}-${item.discountType}'),
          initialValue: item.discount == 0 ? '' : item.discount.toString(),
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          textAlign: TextAlign.center,
          style: TextStyle(color: c.textPrimary, fontSize: 14.sp, fontWeight: FontWeight.w700),
          decoration: InputDecoration(
            isDense: true,
            contentPadding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 12.h),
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
            final parsed = double.tryParse(v.replaceAll(',', '.')) ?? 0;
            _updateProductAt(index, item.copyWith(discount: parsed));
          },
        ),
      ],
    );
  }

  Widget _buildTotalField(
    BuildContext context,
    AppLocalizations loc,
    AppThemeColors c,
    EditInvoiceProductItemModel item,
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
              child: Icon(Icons.payments_rounded, size: 12.sp, color: AppColors.primary),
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
            ],
          ),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.attach_money_rounded, size: 22.sp, color: AppColors.textOnPrimary.withOpacity(0.95)),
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

  @override
  Widget build(BuildContext context) {
    final loc = LocalizationProvider.localizationsOf(context);

    return BlocListener<InvoiceDetailsCubit, InvoiceDetailsState>(
      listener: (context, state) {
        if (state is InvoiceDetailsUpdateSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(loc.invoiceUpdatedSuccessfully),
              backgroundColor: AppColors.success,
            ),
          );
          Navigator.of(context).pop(true);
        } else if (state is InvoiceDetailsUpdateError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: AppColors.error,
            ),
          );
        }
      },
      child: BlocConsumer<InvoiceDetailsCubit, InvoiceDetailsState>(
        listenWhen: (_, current) => current is InvoiceDetailsSuccess,
        listener: (context, state) {
          if (state is InvoiceDetailsSuccess && state.invoice.id == widget.invoiceId) {
            _populateFromInvoice(state.invoice);
          }
        },
        buildWhen: (prev, current) {
          if (current is InvoiceDetailsSuccess && current.invoice.id == widget.invoiceId && !_formPopulated) {
            return true;
          }
          if (current is InvoiceDetailsLoading || current is InvoiceDetailsError) return true;
          return false;
        },
        builder: (context, state) {
          if (state is InvoiceDetailsLoading && !_formPopulated) {
            return Scaffold(
              backgroundColor: context.appThemeColors.background,
              appBar: AppBar(
                backgroundColor: context.appThemeColors.surface,
                elevation: 0,
                leading: IconButton(
                  icon: Icon(Icons.arrow_back, color: context.appThemeColors.textPrimary),
                  onPressed: () => Navigator.of(context).pop(),
                ),
                title: Text(
                  loc.editInvoice,
                  style: TextStyle(
                    color: context.appThemeColors.textPrimary,
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              body: Center(child: CircularProgressIndicator(color: AppColors.primary)),
            );
          }
          if (state is InvoiceDetailsError && !_formPopulated) {
            return Scaffold(
              backgroundColor: context.appThemeColors.background,
              appBar: AppBar(
                backgroundColor: context.appThemeColors.surface,
                elevation: 0,
                leading: IconButton(
                  icon: Icon(Icons.arrow_back, color: context.appThemeColors.textPrimary),
                  onPressed: () => Navigator.of(context).pop(),
                ),
                title: Text(
                  loc.editInvoice,
                  style: TextStyle(
                    color: context.appThemeColors.textPrimary,
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              body: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      state.message,
                      style: TextStyle(
                        color: context.appThemeColors.textSecondary,
                        fontSize: 16.sp,
                      ),
                    ),
                    SizedBox(height: 16.h),
                    PrimaryButton(
                      title: loc.retry,
                      onPressed: () {
                        context.read<InvoiceDetailsCubit>().getInvoiceDetails(widget.invoiceId);
                      },
                    ),
                  ],
                ),
              ),
            );
          }

          return Scaffold(
            backgroundColor: context.appThemeColors.background,
            appBar: AppBar(
              backgroundColor: context.appThemeColors.surface,
              elevation: 0,
              leading: IconButton(
                icon: Icon(Icons.arrow_back, color: context.appThemeColors.textPrimary),
                onPressed: () => Navigator.of(context).pop(),
              ),
              title: Text(
                loc.editInvoice,
                style: TextStyle(
                  color: context.appThemeColors.textPrimary,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
              actions: [
                BlocBuilder<InvoiceDetailsCubit, InvoiceDetailsState>(
                  builder: (context, state) {
                    final isLoading = state is InvoiceDetailsUpdating;
                    return TextButton(
                      onPressed: isLoading ? null : _submitForm,
                      child: isLoading
                          ? SizedBox(
                              width: 16.w,
                              height: 16.h,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor: AlwaysStoppedAnimation<Color>(AppColors.secondary),
                              ),
                            )
                          : Text(
                              loc.updateInvoice,
                              style: TextStyle(color: AppColors.secondary),
                            ),
                    );
                  },
                ),
              ],
            ),
            body: _isLoadingSettings || _isLoadingPaymentTerms
                ? Center(child: CircularProgressIndicator(color: AppColors.primary))
                : SingleChildScrollView(
                    padding: EdgeInsets.all(16.w),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TextFormField(
                            controller: _referenceController,
                            enabled: _referenceCanChange,
                            decoration: InputDecoration(
                              labelText: loc.reference,
                              labelStyle: TextStyle(color: context.appThemeColors.textSecondary),
                              hintText: loc.reference,
                              filled: true,
                              fillColor: _referenceCanChange
                                  ? context.appThemeColors.surface
                                  : context.appThemeColors.surfaceVariant,
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12.r), borderSide: BorderSide(color: context.appThemeColors.border)),
                              enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12.r), borderSide: BorderSide(color: context.appThemeColors.border)),
                              disabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12.r), borderSide: BorderSide(color: context.appThemeColors.border.withOpacity(0.5))),
                              focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12.r), borderSide: BorderSide(color: AppColors.secondary, width: 2)),
                            ),
                            style: TextStyle(
                              color: _referenceCanChange ? context.appThemeColors.textPrimary : context.appThemeColors.textSecondary,
                              fontSize: 15.sp,
                            ),
                          ),
                          SizedBox(height: 16.h),
                          AppTextField(
                            controller: _descriptionController,
                            hint: loc.invoiceDescription,
                            maxLines: 3,
                          ),
                          SizedBox(height: 16.h),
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
                          SizedBox(height: 16.h),
                          if (_paymentTerms.isNotEmpty)
                            DropdownButtonFormField<PaymentTerm>(
                              value: _selectedPaymentTerm,
                              decoration: InputDecoration(
                                labelText: loc.paymentTerms,
                                labelStyle: TextStyle(color: context.appThemeColors.textSecondary),
                                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12.r), borderSide: BorderSide(color: context.appThemeColors.border)),
                                enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12.r), borderSide: BorderSide(color: context.appThemeColors.border)),
                                focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12.r), borderSide: BorderSide(color: AppColors.secondary, width: 2)),
                                filled: true,
                                fillColor: context.appThemeColors.surface,
                              ),
                              dropdownColor: context.appThemeColors.surface,
                              style: TextStyle(color: context.appThemeColors.textPrimary),
                              items: _paymentTerms
                                  .map((term) => DropdownMenuItem<PaymentTerm>(
                                        value: term,
                                        child: Text(term.paymentCondition, style: TextStyle(color: context.appThemeColors.textPrimary)),
                                      ))
                                  .toList(),
                              onChanged: (value) => setState(() => _selectedPaymentTerm = value),
                            ),
                          SizedBox(height: 16.h),
                          DropdownButtonFormField<String>(
                            value: _selectedStatus,
                            decoration: InputDecoration(
                              labelText: loc.invoiceStatus,
                              labelStyle: TextStyle(color: context.appThemeColors.textSecondary),
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12.r), borderSide: BorderSide(color: context.appThemeColors.border)),
                              enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12.r), borderSide: BorderSide(color: context.appThemeColors.border)),
                              focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12.r), borderSide: BorderSide(color: AppColors.secondary, width: 2)),
                              filled: true,
                              fillColor: context.appThemeColors.surface,
                            ),
                            dropdownColor: context.appThemeColors.surface,
                            style: TextStyle(color: context.appThemeColors.textPrimary),
                            items: ['pending', 'paid', 'cancelled', 'draft', 'partially']
                                .map((status) => DropdownMenuItem<String>(
                                      value: status,
                                      child: Text(
                                        _statusToDisplayString(status, loc).toUpperCase(),
                                        style: TextStyle(color: context.appThemeColors.textPrimary),
                                      ),
                                    ))
                                .toList(),
                            onChanged: (value) => setState(() => _selectedStatus = value),
                          ),
                          SizedBox(height: 16.h),
                          DropdownButtonFormField<String>(
                            value: _selectedType,
                            decoration: InputDecoration(
                              labelText: loc.type,
                              labelStyle: TextStyle(color: context.appThemeColors.textSecondary),
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12.r), borderSide: BorderSide(color: context.appThemeColors.border)),
                              enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12.r), borderSide: BorderSide(color: context.appThemeColors.border)),
                              focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12.r), borderSide: BorderSide(color: AppColors.secondary, width: 2)),
                              filled: true,
                              fillColor: context.appThemeColors.surface,
                            ),
                            dropdownColor: context.appThemeColors.surface,
                            style: TextStyle(color: context.appThemeColors.textPrimary),
                            items: ['new', 'draft']
                                .map((type) => DropdownMenuItem<String>(
                                      value: type,
                                      child: Text(
                                        type.toUpperCase(),
                                        style: TextStyle(color: context.appThemeColors.textPrimary),
                                      ),
                                    ))
                                .toList(),
                            onChanged: (value) => setState(() => _selectedType = value),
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
                                    PrimaryButton(
                                      title: loc.add,
                                      onPressed: _addProduct,
                                      leadingIcon: Icons.add_circle_outline_rounded,
                                    ),
                                    PopupMenuButton<String>(
                                padding: EdgeInsets.zero,
                                icon: Icon(Icons.more_vert, color: context.appThemeColors.textPrimary, size: 24.sp),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
                                onSelected: (value) {
                                  if (value == 'create_product') {
                                    Navigator.of(context).push(
                                      MaterialPageRoute(
                                        builder: (_) => const QuickCreateProductScreen(),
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
                                        Icon(Icons.add_box_rounded, size: 20.sp, color: context.appThemeColors.textPrimary),
                                        SizedBox(width: 12.w),
                                        Text('${loc.create} ${loc.product}', style: TextStyle(fontSize: 14.sp, color: context.appThemeColors.textPrimary)),
                                      ],
                                    ),
                                  ),
                                  PopupMenuItem<String>(
                                    value: 'create_client',
                                    child: Row(
                                      children: [
                                        Icon(Icons.person_add_rounded, size: 20.sp, color: context.appThemeColors.textPrimary),
                                        SizedBox(width: 12.w),
                                        Text('${loc.create} ${loc.client}', style: TextStyle(fontSize: 14.sp, color: context.appThemeColors.textPrimary)),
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
                                border: Border.all(color: context.appThemeColors.border.withOpacity(0.3), width: 1),
                              ),
                              child: Column(
                                children: [
                                  Icon(Icons.inventory_2_outlined, size: 48.sp, color: context.appThemeColors.textSecondary.withOpacity(0.5)),
                                  SizedBox(height: 12.h),
                                  Text(
                                    loc.noProductsAdded,
                                    style: TextStyle(color: context.appThemeColors.textSecondary, fontSize: 14.sp),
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
                                      colors: [c.surface, c.surface.withOpacity(0.98), c.surface.withOpacity(0.95)],
                                      stops: const [0.0, 0.5, 1.0],
                                    ),
                                    borderRadius: BorderRadius.circular(24.r),
                                    border: Border.all(color: AppColors.primary.withOpacity(0.15), width: 2),
                                    boxShadow: [
                                      BoxShadow(color: AppColors.primary.withOpacity(0.12), blurRadius: 24, offset: const Offset(0, 8), spreadRadius: -2),
                                      BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 16, offset: const Offset(0, 4)),
                                    ],
                                  ),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(24.r),
                                    child: Padding(
                                      padding: EdgeInsets.all(12.w),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              Container(
                                                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                                                decoration: BoxDecoration(
                                                  gradient: LinearGradient(
                                                    colors: [AppColors.primary, AppColors.primary.withOpacity(0.85), AppColors.primary.withOpacity(0.7)],
                                                  ),
                                                  borderRadius: BorderRadius.circular(10.r),
                                                ),
                                                child: Row(
                                                  mainAxisSize: MainAxisSize.min,
                                                  children: [
                                                    Icon(Icons.inventory_2_rounded, size: 14.sp, color: AppColors.textOnPrimary),
                                                    SizedBox(width: 6.w),
                                                    Text('#${index + 1}', style: TextStyle(color: AppColors.textOnPrimary, fontSize: 13.sp, fontWeight: FontWeight.w800, letterSpacing: 0.5)),
                                                  ],
                                                ),
                                              ),
                                              SizedBox(width: 14.w),
                                              Expanded(
                                                child: Bounce(
                                                  onTap: () => _showProductPicker(context, index),
                                                  child: Container(
                                                    padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                                                    decoration: BoxDecoration(
                                                      gradient: LinearGradient(colors: [c.surface.withOpacity(0.9), c.surface.withOpacity(0.7)]),
                                                      borderRadius: BorderRadius.circular(16.r),
                                                      border: Border.all(color: c.border.withOpacity(0.15), width: 1.5),
                                                    ),
                                                    child: Row(
                                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                      children: [
                                                        Expanded(
                                                          child: Text(
                                                            _productDisplayName(item, loc),
                                                            style: TextStyle(
                                                              color: item.productId != 0 ? c.textPrimary : c.textSecondary,
                                                              fontSize: 14.sp,
                                                              fontWeight: FontWeight.w600,
                                                            ),
                                                            overflow: TextOverflow.ellipsis,
                                                          ),
                                                        ),
                                                        Icon(Icons.keyboard_arrow_down_rounded, size: 20.sp, color: AppColors.primary),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              SizedBox(width: 6.w),
                                              Bounce(
                                                onTap: () => _removeProduct(index),
                                                child: Container(
                                                  padding: EdgeInsets.all(12.w),
                                                  decoration: BoxDecoration(
                                                    gradient: LinearGradient(colors: [AppColors.error.withOpacity(0.12), AppColors.error.withOpacity(0.08)]),
                                                    borderRadius: BorderRadius.circular(14.r),
                                                    border: Border.all(color: AppColors.error.withOpacity(0.25), width: 1.5),
                                                  ),
                                                  child: Icon(Icons.delete_outline_rounded, color: AppColors.error, size: 20.sp),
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
                                                  AppColors.primary.withOpacity(0.2),
                                                  AppColors.primary.withOpacity(0.4),
                                                  AppColors.primary.withOpacity(0.2),
                                                  Colors.transparent,
                                                ],
                                                stops: const [0.0, 0.25, 0.5, 0.75, 1.0],
                                              ),
                                              borderRadius: BorderRadius.circular(2.r),
                                            ),
                                          ),
                                          SizedBox(height: 16.h),
                                          Row(
                                            children: [
                                              Expanded(child: _buildQuantityField(context, loc, c, item, index)),
                                              SizedBox(width: 4.w),
                                              Expanded(child: _buildDiscountTypeField(context, loc, c, item, index)),
                                              SizedBox(width: 4.w),
                                              Expanded(child: _buildDiscountValueField(context, loc, c, item, index)),
                                              SizedBox(width: 4.w),
                                              Expanded(child: _buildTotalField(context, loc, c, item, index)),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              }),
                            ),
                          SizedBox(height: 24.h),
                          Container(
                            decoration: BoxDecoration(
                              color: context.appThemeColors.surface,
                              borderRadius: BorderRadius.circular(16.r),
                              border: Border.all(color: context.appThemeColors.border.withOpacity(0.3), width: 1),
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
                                        title: loc.update,
                                        onPressed: _submitForm,
                                        height: 48.h,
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
                                      gradient: const LinearGradient(colors: [Color(0xFF1239D8), Color(0xFF275BFF)], begin: Alignment.centerLeft, end: Alignment.centerRight),
                                      borderRadius: BorderRadius.circular(16.r),
                                    ),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.end,
                                      children: [
                                        Text(
                                          loc.invoiceDetails,
                                          style: TextStyle(color: Colors.white.withOpacity(0.9), fontSize: 14.sp, fontWeight: FontWeight.w600),
                                        ),
                                        SizedBox(height: 12.h),
                                        Text(
                                          '${_invoiceSubtotal.toStringAsFixed(2)} ${loc.sar}',
                                          style: TextStyle(color: Colors.white, fontSize: 20.sp, fontWeight: FontWeight.w600),
                                        ),
                                        SizedBox(height: 4.h),
                                        Text(
                                          loc.totalAmount,
                                          style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 13.sp),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 24.h),
                          SectionTitleWidget(title: loc.termsAndConditions),
                          SizedBox(height: 12.h),
                          AppTextField(
                            controller: _termsConditionsController,
                            hint: loc.termsAndConditions,
                            maxLines: 4,
                          ),
                          SizedBox(height: 16.h),
                          SectionTitleWidget(title: loc.notes),
                          SizedBox(height: 12.h),
                          AppTextField(
                            controller: _notesController,
                            hint: loc.invoiceNotes,
                            maxLines: 3,
                          ),
                          SizedBox(height: 32.h),
                        ],
                      ),
                    ),
                  ),
          );
        },
      ),
    );
  }
}

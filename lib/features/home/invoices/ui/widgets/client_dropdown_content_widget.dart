import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:sawi/core/theme/app_theme_colors.dart';
import '../../../../../core/localization/localization_provider.dart';
import '../../../clients/models/api_client_model.dart';

/// Dropdown content with search field and filtered client list.
class ClientDropdownContentWidget extends StatefulWidget {
  const ClientDropdownContentWidget({
    super.key,
    required this.clients,
    required this.searchHint,
    required this.themeColors,
    required this.onSelect,
    required this.onClose,
  });

  final List<ApiClientModel> clients;
  final String searchHint;
  final AppThemeColors themeColors;
  final void Function(ApiClientModel client) onSelect;
  final VoidCallback onClose;

  @override
  State<ClientDropdownContentWidget> createState() =>
      _ClientDropdownContentWidgetState();
}

class _ClientDropdownContentWidgetState
    extends State<ClientDropdownContentWidget> {
  final _searchController = TextEditingController();
  final _searchFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _searchFocusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  List<ApiClientModel> get _filteredClients {
    final query = _searchController.text.trim().toLowerCase();
    if (query.isEmpty) return widget.clients;
    return widget.clients.where((c) {
      final name = c.clientName.toLowerCase();
      final legal = (c.companyLegalName ?? '').toLowerCase();
      final email = (c.contact?.primaryContactEmail ?? '').toLowerCase();
      return name.contains(query) ||
          legal.contains(query) ||
          email.contains(query);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.themeColors;
    final loc = LocalizationProvider.localizationsOf(context);
    final filtered = _filteredClients;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: EdgeInsets.fromLTRB(12.w, 12.h, 12.w, 8.h),
          child: TextField(
            controller: _searchController,
            focusNode: _searchFocusNode,
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              hintText: widget.searchHint,
              prefixIcon: Icon(
                Icons.search_rounded,
                size: 22.sp,
                color: c.textSecondary,
              ),
              filled: true,
              fillColor: c.surfaceVariant,
              contentPadding: EdgeInsets.symmetric(
                horizontal: 14.w,
                vertical: 12.h,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: BorderSide(color: c.border.withOpacity(0.3)),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: BorderSide(color: c.border.withOpacity(0.3)),
              ),
            ),
            style: TextStyle(
              color: c.textPrimary,
              fontSize: 14.sp,
            ),
          ),
        ),
        Flexible(
          child: filtered.isEmpty
              ? Padding(
                  padding: EdgeInsets.all(24.w),
                  child: Center(
                    child: Text(
                      loc.noClientsFound,
                      style: TextStyle(
                        color: c.textSecondary,
                        fontSize: 14.sp,
                      ),
                    ),
                  ),
                )
              : ListView.builder(
                  shrinkWrap: true,
                  padding: EdgeInsets.only(bottom: 12.h),
                  itemCount: filtered.length,
                  itemBuilder: (context, index) {
                    final client = filtered[index];
                    return InkWell(
                      onTap: () => widget.onSelect(client),
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 12.w,
                          vertical: 10.h,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              client.clientName,
                              style: TextStyle(
                                color: c.textPrimary,
                                fontWeight: FontWeight.w600,
                                fontSize: 15.sp,
                              ),
                            ),
                            if (client.companyLegalName != null ||
                                client.contact?.primaryContactEmail != null)
                              Padding(
                                padding: EdgeInsets.only(top: 2.h),
                                child: Text(
                                  [
                                    client.companyLegalName,
                                    client.contact?.primaryContactEmail,
                                  ].whereType<String>().join(' · '),
                                  style: TextStyle(
                                    color: c.textSecondary,
                                    fontSize: 12.sp,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }
}

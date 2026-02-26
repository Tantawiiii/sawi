
import 'package:flutter/material.dart';

class InvoiceSummaryCard {
  final String? title;
  final double? amount;
  final int? total;
  final IconData? icon;
  final String? svgAsset;
  final VoidCallback? onTap;

  InvoiceSummaryCard({
     this.title,
     this.amount,
   this.total,
    this.icon,
    this.svgAsset,
    this.onTap,
  }) : assert(icon != null || svgAsset != null);
}
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/register_cubit.dart';

/// Widget that initializes data fetching when the cubit becomes available
class RegisterFormInitializer extends StatefulWidget {
  const RegisterFormInitializer({
    super.key,
    required this.child,
    required this.onInitialized,
  });

  final Widget child;
  final VoidCallback onInitialized;

  @override
  State<RegisterFormInitializer> createState() =>
      _RegisterFormInitializerState();
}

class _RegisterFormInitializerState extends State<RegisterFormInitializer> {
  bool _hasInitialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_hasInitialized) {
      _hasInitialized = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          final cubit = context.read<RegisterCubit>();
          cubit.fetchCompanyTypes();
          cubit.fetchBusinessActivities();
          cubit.fetchCompanySizes();
          cubit.fetchRevenueRanges();
          cubit.fetchBanks();
          cubit.fetchCities();
          widget.onInitialized();
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}

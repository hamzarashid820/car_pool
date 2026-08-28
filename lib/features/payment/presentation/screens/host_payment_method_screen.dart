import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/route_names.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_dimensions.dart';
import '../../../../app/theme/app_shadows.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../shared/widgets/cards/app_card.dart';
import '../../../../core/responsive/responsive_container.dart';
import '../../../../shared/widgets/loaders/app_loader.dart';
import '../../../../shared/widgets/states/empty_state.dart';
import '../../../../shared/widgets/states/error_state.dart';
import '../../models/ledger_entry.dart';

class HostPaymentMethodScreen extends StatefulWidget {
  const HostPaymentMethodScreen({super.key});

  @override
  State<HostPaymentMethodScreen> createState() =>
      _HostPaymentMethodScreenState();
}

class _HostPaymentMethodScreenState extends State<HostPaymentMethodScreen> {
  List<LedgerEntry> _entries = [];
  bool _isLoading = true;
  bool _hasError = false;

  @override
  void initState() {
    super.initState();
    _loadEntries();
  }

  void _loadEntries() {
    setState(() {
      _isLoading = true;
      _hasError = false;
    });

    Future.delayed(const Duration(milliseconds: 500), () {
      setState(() {
        _entries = const [
          LedgerEntry(
            title: 'Entry A (Subscription):',
            lines: ['Rider (Monthly)', 'Date: May 15, 2026', 'Type: Monthly'],
            status: 'Disbursed',
            statusColor: AppColors.success,
          ),
          LedgerEntry(
            title: 'Entry B (Ride Fare):',
            lines: ['Rider (Daily)'],
            status: 'Processing',
            statusColor: AppColors.warning,
          ),
          LedgerEntry(
            title: 'Entry C (Fee):',
            lines: ['Featured Listing', 'Date: May 15, 2026'],
            status: null,
            statusColor: null,
          ),
        ];
        _isLoading = false;
        _hasError = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: Container(
          decoration: BoxDecoration(boxShadow: AppShadows.appbarShadow),
          child: AppBar(
            backgroundColor: AppColors.surface,
            elevation: 0,
            shadowColor: Colors.transparent,
            surfaceTintColor: Colors.transparent,
            foregroundColor: AppColors.textPrimary,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => context.goNamed(RouteNames.home),
            ),
            title: Text(
              'Payment Method',
              style: AppTextStyles.headingSmall.copyWith(
                fontSize: AppDimensions.sp(context, 18),
              ),
            ),
            centerTitle: true,
          ),
        ),
      ),
      body: ResponsiveContainer(
        child: _isLoading
            ? const AppLoader(message: 'Loading ledger entries...')
            : _hasError
            ? ErrorState(
                title: 'Oops!',
                message: 'Failed to load ledger entries. Please try again.',
                onRetry: _loadEntries,
              )
            : _entries.isEmpty
            ? const EmptyState(
                title: 'No Entries',
                message: 'No ledger entries found.',
                icon: Icon(Icons.account_balance_wallet_outlined),
              )
            : SingleChildScrollView(
                padding: EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(height: AppSpacing.lg),
                    Row(
                      children: [
                        Expanded(
                          child: _buildLogoCard(
                            AppImages.easypaisaLogo,
                            context,
                          ),
                        ),
                        SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: _buildLogoCard(
                            AppImages.jazzcashLogo,
                            context,
                          ),
                        ),
                        SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: _buildLogoCard(AppImages.visaLogo, context),
                        ),
                      ],
                    ),
                    SizedBox(height: AppSpacing.xxxl),
                    AppCard(
                      padding: EdgeInsets.all(AppSpacing.lg),
                      boxShadow: AppShadows.user_payment_card,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Financial Ledger',
                            style: AppTextStyles.titleLarge.copyWith(
                              fontSize: AppDimensions.sp(context, 16),
                            ),
                          ),
                          SizedBox(height: AppSpacing.lg),
                          ListView.separated(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: _entries.length,
                            separatorBuilder: (context, index) =>
                                SizedBox(height: AppSpacing.lg),
                            itemBuilder: (context, index) {
                              return _buildLedgerRow(_entries[index], context);
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }

  Widget _buildLogoCard(String assetPath, BuildContext context) {
    return AppCard(
      padding: EdgeInsets.symmetric(
        vertical: AppSpacing.md,
        horizontal: AppSpacing.sm,
      ),
      boxShadow: AppShadows.card,
      child: Image.asset(
        assetPath,
        height: AppDimensions.w(context, 75),
        fit: BoxFit.contain,
      ),
    );
  }

  Widget _buildLedgerRow(LedgerEntry entry, BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CircleAvatar(
          radius: AppDimensions.avatarMd / 2,
          backgroundColor: AppColors.grey200,
        ),
        SizedBox(width: AppSpacing.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                entry.title,
                style: AppTextStyles.titleLarge.copyWith(
                  fontSize: AppDimensions.sp(context, 16),
                ),
              ),
              SizedBox(height: AppSpacing.xxs),
              for (final String line in entry.lines)
                Text(
                  line,
                  style: AppTextStyles.bodySmall.copyWith(
                    fontSize: AppDimensions.sp(context, 13),
                    color: AppColors.textSecondary,
                  ),
                ),
              if (entry.status != null) ...[
                SizedBox(height: AppSpacing.xxs),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Status: ',
                      style: AppTextStyles.bodySmall.copyWith(
                        fontSize: AppDimensions.sp(context, 13),
                        color: AppColors.textSecondary,
                      ),
                    ),
                    Text(
                      entry.status!,
                      style: AppTextStyles.bodySmall.copyWith(
                        fontSize: AppDimensions.sp(context, 13),
                        color: entry.statusColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

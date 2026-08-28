import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/route_names.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_dimensions.dart';
import '../../../../app/theme/app_radius.dart';
import '../../../../app/theme/app_shadows.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../shared/widgets/cards/app_card.dart';
import '../../../../core/responsive/responsive_container.dart';
import '../../../../shared/widgets/loaders/app_loader.dart';
import '../../../../shared/widgets/states/empty_state.dart';
import '../../../../shared/widgets/states/error_state.dart';
import '../../models/transaction_item.dart';

class UserPaymentMethodScreen extends StatefulWidget {
  const UserPaymentMethodScreen({super.key});

  @override
  State<UserPaymentMethodScreen> createState() =>
      _UserPaymentMethodScreenState();
}

class _UserPaymentMethodScreenState extends State<UserPaymentMethodScreen> {
  List<TransactionItem> _transactions = [];
  bool _isLoading = true;
  bool _hasError = false;

  @override
  void initState() {
    super.initState();
    _loadTransactions();
  }

  void _loadTransactions() {
    setState(() {
      _isLoading = true;
      _hasError = false;
    });

    Future.delayed(const Duration(milliseconds: 500), () {
      setState(() {
        _transactions = const [
          TransactionItem(
            title: 'Ride Payment',
            subtitle: 'Asif Khan (Daily)',
            amount: '-250 PKR',
            isCredit: false,
            isHighlighted: false,
          ),
          TransactionItem(
            title: 'Wallet Top-up',
            subtitle: 'Easypaisa',
            amount: '+1000 PKR',
            isCredit: true,
            isHighlighted: false,
          ),
          TransactionItem(
            title: 'Monthly Payment',
            subtitle: 'Advance',
            amount: '-5,500 PKR',
            isCredit: false,
            isHighlighted: true,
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
            ? const AppLoader(message: 'Loading transactions...')
            : _hasError
            ? ErrorState(
                title: 'Oops!',
                message: 'Failed to load transactions. Please try again.',
                onRetry: _loadTransactions,
              )
            : _transactions.isEmpty
            ? const EmptyState(
                title: 'No Transactions',
                message: 'You don\'t have any transactions yet.',
                icon: Icon(Icons.payment_outlined),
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
                            selected: true,
                            context: context,
                          ),
                        ),
                        SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: _buildLogoCard(
                            AppImages.jazzcashLogo,
                            context: context,
                          ),
                        ),
                        SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: _buildLogoCard(
                            AppImages.visaLogo,
                            context: context,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: AppSpacing.xxl),
                    Text(
                      'TRANSACTION HISTORY',
                      style: AppTextStyles.label.copyWith(
                        fontSize: AppDimensions.sp(context, 11),
                      ),
                    ),
                    SizedBox(height: AppSpacing.lg),
                    ..._transactions.map(
                      (transaction) => Padding(
                        padding: EdgeInsets.only(bottom: AppSpacing.md),
                        child: _buildTransactionCard(transaction, context),
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }

  Widget _buildLogoCard(
    String assetPath, {
    bool selected = false,
    required BuildContext context,
  }) {
    return AppCard(
      padding: EdgeInsets.symmetric(
        vertical: AppSpacing.lg,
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

  Widget _buildTransactionCard(
    TransactionItem transaction,
    BuildContext context,
  ) {
    final Color backgroundColor = transaction.isHighlighted
        ? AppColors.primary
        : AppColors.surface;
    final Color textColor = transaction.isHighlighted
        ? AppColors.white
        : AppColors.textPrimary;
    final Color subtitleColor = transaction.isHighlighted
        ? AppColors.grey300
        : AppColors.textSecondary;
    final Color amountColor = transaction.isHighlighted
        ? AppColors.white
        : transaction.isCredit
        ? AppColors.success
        : AppColors.error;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.md,
      ),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: transaction.isHighlighted
            ? null
            : Border.all(
                color: AppColors.border,
                width: AppDimensions.borderWidth,
              ),
      ),
      child: Row(
        children: [
          Icon(
            transaction.title == 'Ride Payment'
                ? Icons.directions_car_outlined
                : Icons.credit_card_outlined,
            color: textColor,
            size: AppDimensions.w(context, 24),
          ),
          SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  transaction.title,
                  style: AppTextStyles.titleLarge.copyWith(
                    fontSize: AppDimensions.sp(context, 16),
                    color: textColor,
                  ),
                ),
                SizedBox(height: AppSpacing.xxs),
                Text(
                  transaction.subtitle,
                  style: AppTextStyles.bodySmall.copyWith(
                    fontSize: AppDimensions.sp(context, 13),
                    color: subtitleColor,
                  ),
                ),
              ],
            ),
          ),
          Text(
            transaction.amount,
            style: AppTextStyles.bodyMedium.copyWith(
              fontSize: AppDimensions.sp(context, 14),
              color: amountColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/route_names.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_dimensions.dart';
import '../../../../app/theme/app_radius.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../shared/widgets/cards/app_card.dart';
import '../../../../core/responsive/responsive_container.dart';
import '../../../../shared/widgets/loaders/app_loader.dart';
import '../../../../shared/widgets/states/empty_state.dart';
import '../../../../shared/widgets/states/error_state.dart';
import '../../models/contact_action.dart';
import '../../models/faq_item.dart';

class HelpScreen extends StatefulWidget {
  const HelpScreen({
    super.key,
    this.onCallUs,
    this.onEmailUs,
    this.onStartLiveChat,
  });

  final VoidCallback? onCallUs;
  final VoidCallback? onEmailUs;
  final VoidCallback? onStartLiveChat;

  @override
  State<HelpScreen> createState() => _HelpScreenState();
}

class _HelpScreenState extends State<HelpScreen> {
  List<FaqItem> _faqs = [];
  bool _isLoading = true;
  bool _hasError = false;

  @override
  void initState() {
    super.initState();
    _loadFaqs();
  }

  void _loadFaqs() {
    setState(() {
      _isLoading = true;
      _hasError = false;
    });

    Future.delayed(const Duration(milliseconds: 500), () {
      setState(() {
        _faqs = const [
          FaqItem(
            question: 'Can I change my phone number after registration?',
            answer:
                'Yes, you can. Go to Side Panel, Edit Profile to update your mobile number. Note that you will need to verify the new number via an OTP.',
          ),
          FaqItem(
            question:
                'What is the difference between a "Daily Ride" and "Monthly Commute"?',
            answer:
                'Daily Ride: Best for one-time or urgent single trips on a specific day.\n\nMonthly Commute: Designed for regular office and university goers. It allows you to reserve a seat with the same verified Host (driver) for the entire month, eliminating the hassle of daily bookings.',
          ),
          FaqItem(
            question: 'Can I cancel a booked ride if my plans change?',
            answer:
                'Yes, you can cancel your ride by tapping the "Cancel Booking" button on your active ride screen. However, please try to cancel at least 1 hour before the scheduled departure time out of respect for your Host\'s schedule.',
          ),
          FaqItem(
            question: 'What payment methods are accepted in the app?',
            answer:
                'You can securely link your EasyPaisa, JazzCash, or Debit/Credit Card by navigating to Side Panel > Payment Methods. Cash on delivery (Cash to Host) is also available for daily rides.',
          ),
        ];
        _isLoading = false;
        _hasError = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<ContactAction> contactActions = [
      ContactAction(
        icon: Icons.call_outlined,
        title: 'Call Us',
        subtitle: '(021) 000 000',
        onTap: widget.onCallUs,
      ),
      ContactAction(
        icon: Icons.email_outlined,
        title: 'Email Us',
        subtitle: '123@gmail.com',
        onTap: widget.onEmailUs,
      ),
    ];

    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        foregroundColor: AppColors.textPrimary,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.goNamed(RouteNames.home),
        ),
        title: Text(
          'Help',
          style: AppTextStyles.headingSmall.copyWith(
            fontSize: AppDimensions.sp(context, 18),
          ),
        ),
        centerTitle: true,
      ),
      body: _isLoading
          ? const AppLoader(message: 'Loading help content...')
          : _hasError
          ? ErrorState(
              title: 'Oops!',
              message: 'Failed to load help content. Please try again.',
              onRetry: _loadFaqs,
            )
          : _faqs.isEmpty
          ? const EmptyState(
              title: 'No FAQs Available',
              message: 'No frequently asked questions found.',
              icon: Icon(Icons.help_outline),
            )
          : SingleChildScrollView(
              padding: EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Center(
                    child: Text(
                      "FAQ's",
                      style: AppTextStyles.titleLarge.copyWith(
                        fontSize: AppDimensions.sp(context, 16),
                      ),
                    ),
                  ),
                  SizedBox(height: AppSpacing.xxl),
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _faqs.length,
                    separatorBuilder: (context, index) =>
                        SizedBox(height: AppSpacing.xxl),
                    itemBuilder: (context, index) {
                      final FaqItem faq = _faqs[index];
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            faq.question,
                            style: AppTextStyles.titleLarge.copyWith(
                              fontSize: AppDimensions.sp(context, 16),
                            ),
                          ),
                          SizedBox(height: AppSpacing.sm),
                          Text(
                            faq.answer,
                            style: AppTextStyles.bodyMedium.copyWith(
                              fontSize: AppDimensions.sp(context, 14),
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                  SizedBox(height: AppSpacing.xxl),
                  Text(
                    'Still need help?',
                    style: AppTextStyles.titleLarge.copyWith(
                      fontSize: AppDimensions.sp(context, 16),
                    ),
                  ),
                  SizedBox(height: AppSpacing.lg),
                  Row(
                    children: [
                      for (int i = 0; i < contactActions.length; i++) ...[
                        if (i != 0) SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: _buildContactCard(contactActions[i], context),
                        ),
                      ],
                    ],
                  ),
                  SizedBox(height: AppSpacing.lg),
                  AppCard(
                    onTap: widget.onStartLiveChat,
                    border: Border.all(
                      color: AppColors.border,
                      width: AppDimensions.borderWidth,
                    ),
                    padding: EdgeInsets.symmetric(
                      vertical: AppSpacing.lg,
                      horizontal: AppSpacing.lg,
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.chat_bubble_outline,
                          size: AppDimensions.w(context, 24),
                        ),
                        SizedBox(width: AppSpacing.sm),
                        Text(
                          'Start Live Chat',
                          style: AppTextStyles.titleLarge.copyWith(
                            fontSize: AppDimensions.sp(context, 16),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  Widget _buildContactCard(ContactAction action, BuildContext context) {
    return AppCard(
      onTap: action.onTap,
      border: Border.all(
        color: AppColors.border,
        width: AppDimensions.borderWidth,
      ),
      borderRadius: BorderRadius.circular(AppRadius.md),
      padding: EdgeInsets.symmetric(
        vertical: AppSpacing.lg,
        horizontal: AppSpacing.sm,
      ),
      child: Column(
        children: [
          Text(
            action.title,
            style: AppTextStyles.titleLarge.copyWith(
              fontSize: AppDimensions.sp(context, 16),
              fontStyle: FontStyle.italic,
            ),
          ),
          SizedBox(height: AppSpacing.xs),
          Text(
            action.subtitle,
            style: AppTextStyles.bodySmall.copyWith(
              fontSize: AppDimensions.sp(context, 12),
            ),
          ),
        ],
      ),
    );
  }
}

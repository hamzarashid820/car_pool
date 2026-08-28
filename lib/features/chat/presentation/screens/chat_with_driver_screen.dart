import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../../app/router/route_names.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_dimensions.dart';
import '../../../../app/theme/app_radius.dart';
import '../../../../app/theme/app_shadows.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../providers/chat_provider.dart';
import '../../models/message_model.dart';

// ============================================================
// Main Screen
// ============================================================
class ChatWithDriverScreen extends StatelessWidget {
  const ChatWithDriverScreen({super.key, this.onBack});

  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ChatProvider(),
      child: const _ChatScreenContent(),
    );
  }
}

// ============================================================
// Screen Content
// ============================================================
class _ChatScreenContent extends StatelessWidget {
  const _ChatScreenContent();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: const _ChatAppBar(),
      body: Column(
        children: [
          const Expanded(child: _MessageList()),
          Padding(
            padding: EdgeInsets.all(AppSpacing.lg),
            child: const _MessageInput(),
          ),
        ],
      ),
    );
  }
}

// ============================================================
// App Bar
// ============================================================
class _ChatAppBar extends StatelessWidget implements PreferredSizeWidget {
  const _ChatAppBar();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(boxShadow: AppShadows.appbarShadow),
      child: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        shadowColor: Colors.transparent,
        foregroundColor: AppColors.textPrimary,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.goNamed(RouteNames.home),
        ),
        title: Text(
          'Chat With Driver',
          style: AppTextStyles.headingSmall.copyWith(
            fontSize: AppDimensions.sp(context, 18),
          ),
        ),
        centerTitle: true,
        actions: [
          Padding(
            padding: EdgeInsets.only(right: AppSpacing.lg),
            child: Icon(
              Icons.message_outlined,
              size: AppDimensions.w(context, 24),
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

// ============================================================
// Message List
// ============================================================
class _MessageList extends StatelessWidget {
  const _MessageList();

  @override
  Widget build(BuildContext context) {
    final messages = context.watch<ChatProvider>().messages;

    if (messages.isEmpty) {
      return const Center(
        child: Text(
          'No messages yet',
          style: TextStyle(color: AppColors.textSecondary),
        ),
      );
    }

    return ListView.builder(
      padding: EdgeInsets.all(AppSpacing.lg),
      itemCount: messages.length,
      itemBuilder: (context, index) {
        final message = messages[index];
        return Padding(
          padding: EdgeInsets.only(bottom: AppSpacing.md),
          child: _MessageBubble(message: message),
        );
      },
    );
  }
}

// ============================================================
// Message Bubble
// ============================================================
class _MessageBubble extends StatelessWidget {
  const _MessageBubble({required this.message});

  final MessageModel message;

  @override
  Widget build(BuildContext context) {
    final bool isDriver = message.senderId == ChatSenderId.driver;

    final Widget avatar = CircleAvatar(
      radius: AppDimensions.w(context, 16),
      backgroundColor: isDriver ? AppColors.textPrimary : AppColors.grey200,
      child: isDriver
          ? Icon(
              Icons.directions_car,
              size: AppDimensions.w(context, 16),
              color: AppColors.white,
            )
          : Icon(
              Icons.person,
              size: AppDimensions.w(context, 16),
              color: AppColors.white,
            ),
    );

    final Widget bubble = Container(
      constraints: BoxConstraints(maxWidth: AppDimensions.w(context, 260)),
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.md,
      ),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(AppRadius.lg),
          topRight: Radius.circular(AppRadius.lg),
          bottomLeft: isDriver ? Radius.zero : Radius.circular(AppRadius.lg),
          bottomRight: isDriver ? Radius.circular(AppRadius.lg) : Radius.zero,
        ),
        boxShadow: AppShadows.chat_bubbleShadow,
      ),
      child: Text(
        message.message,
        style: AppTextStyles.bodyMedium.copyWith(
          fontSize: AppDimensions.sp(context, 14),
          color: AppColors.textPrimary,
        ),
      ),
    );

    final Widget label = Text(
      isDriver ? 'Driver' : 'You',
      style: AppTextStyles.caption.copyWith(
        fontSize: AppDimensions.sp(context, 12),
        color: AppColors.textSecondary,
      ),
    );

    if (isDriver) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              avatar,
              SizedBox(width: AppSpacing.sm),
              Flexible(child: bubble),
            ],
          ),
          SizedBox(height: AppSpacing.xxs),
          Padding(
            padding: EdgeInsets.only(
              left: AppDimensions.w(context, 32) + AppSpacing.sm,
            ),
            child: label,
          ),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Flexible(child: bubble),
            SizedBox(width: AppSpacing.sm),
            avatar,
          ],
        ),
        SizedBox(height: AppSpacing.xxs),
        Padding(
          padding: EdgeInsets.only(
            right: AppDimensions.w(context, 32) + AppSpacing.sm,
          ),
          child: label,
        ),
      ],
    );
  }
}

// ============================================================
// Message Input
// ============================================================
class _MessageInput extends StatefulWidget {
  const _MessageInput();

  @override
  State<_MessageInput> createState() => _MessageInputState();
}

class _MessageInputState extends State<_MessageInput> {
  final TextEditingController _messageController = TextEditingController();

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  void _sendMessage() {
    final String text = _messageController.text.trim();
    if (text.isEmpty) {
      return;
    }
    context.read<ChatProvider>().sendMessage(text);
    _messageController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.border, width: 1),
              borderRadius: BorderRadius.circular(AppRadius.xl),
            ),
            child: TextField(
              controller: _messageController,
              style: AppTextStyles.bodyMedium.copyWith(
                fontSize: AppDimensions.sp(context, 14),
              ),
              decoration: InputDecoration(
                hintText: 'Type a message',
                hintStyle: AppTextStyles.bodyMedium.copyWith(
                  fontSize: AppDimensions.sp(context, 14),
                  color: AppColors.hint,
                ),
                contentPadding: EdgeInsets.symmetric(
                  horizontal: AppSpacing.lg,
                  vertical: AppSpacing.lg,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppRadius.xl),
                  borderSide: BorderSide.none,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppRadius.xl),
                  borderSide: BorderSide.none,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppRadius.xl),
                  borderSide: const BorderSide(
                    color: AppColors.primary,
                    width: AppDimensions.thickBorderWidth,
                  ),
                ),
              ),
              onSubmitted: (_) => _sendMessage(),
            ),
          ),
        ),
        SizedBox(width: AppSpacing.sm),
        Container(
          decoration: BoxDecoration(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(AppRadius.sm),
          ),
          child: IconButton(
            icon: Icon(
              Icons.send,
              color: AppColors.black,
              size: AppDimensions.w(context, 24),
            ),
            onPressed: _sendMessage,
          ),
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class StatusPill extends StatelessWidget {
  final String label;
  final Color backgroundColor;
  final Color textColor;
  final IconData? leadingIcon;

  const StatusPill({
    super.key,
    required this.label,
    required this.backgroundColor,
    required this.textColor,
    this.leadingIcon,
  });

  factory StatusPill.mint(String label, {IconData? icon}) => StatusPill(
        label: label,
        backgroundColor: AppColors.secondaryContainer,
        textColor: AppColors.onSecondaryContainer,
        leadingIcon: icon,
      );

  factory StatusPill.error(String label) => StatusPill(
        label: label,
        backgroundColor: AppColors.errorContainer,
        textColor: AppColors.onErrorContainer,
      );

  factory StatusPill.neutral(String label) => StatusPill(
        label: label,
        backgroundColor: AppColors.surfaceLow,
        textColor: AppColors.onSurfaceVariant,
      );

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (leadingIcon != null) ...[
            Icon(leadingIcon, size: 13, color: textColor),
            const SizedBox(width: 4),
          ],
          Text(
            label,
            style: AppText.body(11.5, weight: FontWeight.w600, color: textColor),
          ),
        ],
      ),
    );
  }
}

class PortalTopBar extends StatelessWidget {
  final String initials;
  final int noticeCount;
  final VoidCallback onBellTap;
  final VoidCallback onAvatarTap;

  const PortalTopBar({
    super.key,
    required this.initials,
    required this.noticeCount,
    required this.onBellTap,
    required this.onAvatarTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
      decoration: const BoxDecoration(
        color: AppColors.surfaceLowest,
        border: Border(bottom: BorderSide(color: AppColors.borderSubtle)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.surfaceLow,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.outlineVariant),
            ),
            child: Image.asset(
              'assets/images/alkabir_logo.png',
              height: 30,
              fit: BoxFit.contain,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Fall Term 2026', style: AppText.body(12.5, weight: FontWeight.w700, color: AppColors.primary)),
                Text(
                  'Academic Portal',
                  style: AppText.body(11, color: AppColors.onSurfaceVariant),
                ),
              ],
            ),
          ),
          InkWell(
            onTap: onBellTap,
            borderRadius: BorderRadius.circular(999),
            child: Padding(
              padding: const EdgeInsets.all(6),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  const Icon(Icons.notifications_none_rounded, size: 24, color: AppColors.onSurface),
                  if (noticeCount > 0)
                    Positioned(
                      right: 1,
                      top: 1,
                      child: Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: AppColors.primary,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 8),
          InkWell(
            onTap: onAvatarTap,
            borderRadius: BorderRadius.circular(999),
            child: Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: AppColors.surfaceLow,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.outlineVariant),
              ),
              alignment: Alignment.center,
              child: Text(
                initials,
                style: AppText.body(12, weight: FontWeight.w700, color: AppColors.primary),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class SubPageHeader extends StatelessWidget {
  final String title;
  final Widget? trailing;

  const SubPageHeader({
    super.key,
    required this.title,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(8, 10, 16, 10),
      decoration: const BoxDecoration(
        color: AppColors.background,
        border: Border(bottom: BorderSide(color: AppColors.borderSubtle)),
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.of(context).pop(),
            icon: const Icon(Icons.arrow_back_rounded, color: AppColors.onSurface),
          ),
          Expanded(
            child: Text(
              title,
              style: AppText.body(16, weight: FontWeight.w700),
            ),
          ),
          if (trailing != null) trailing!,
        ],
      ),
    );
  }
}

class PortalCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final Color? borderColor;
  final Color? backgroundColor;
  final VoidCallback? onTap;

  const PortalCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.borderColor,
    this.backgroundColor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final container = Container(
      decoration: BoxDecoration(
        color: backgroundColor ?? AppColors.surfaceLowest,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: borderColor ?? AppColors.outlineVariant.withOpacity(0.65)),
      ),
      padding: padding,
      child: child,
    );

    if (onTap == null) return container;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: container,
    );
  }
}

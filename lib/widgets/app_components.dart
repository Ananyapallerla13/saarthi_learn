import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_dimensions.dart';
import '../theme/app_text_styles.dart';
import 'responsive_layout.dart';

class AppIcon extends StatelessWidget {
  const AppIcon(
    this.name, {
    super.key,
    this.color = AppColors.primary,
    this.size = 24,
  });

  final String name;
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(
          name,
          textAlign: TextAlign.center,
          style: AppTextStyles.icon(color, size),
        ),
      ),
    );
  }
}

class AppIconButton extends StatelessWidget {
  const AppIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.color = AppColors.primary,
    this.backgroundColor,
    this.size = 40,
  });

  final String icon;
  final VoidCallback? onPressed;
  final Color color;
  final Color? backgroundColor;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: backgroundColor ?? Colors.transparent,
      borderRadius: BorderRadius.circular(999),
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(999),
        child: SizedBox(
          width: size,
          height: size,
          child: Center(child: AppIcon(icon, color: color, size: 24)),
        ),
      ),
    );
  }
}

class AppIconBadge extends StatelessWidget {
  const AppIconBadge({
    super.key,
    required this.icon,
    this.color = AppColors.primaryAlt,
    this.backgroundColor = AppColors.primarySoft,
    this.size = 48,
    this.iconSize = 28,
    this.compact = false,
  });

  final String icon;
  final Color color;
  final Color backgroundColor;
  final double size;
  final double iconSize;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final badgeSize = compact ? 40.0 : size;
    return Container(
      width: badgeSize,
      height: badgeSize,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Center(
        child: AppIcon(icon, color: color, size: iconSize),
      ),
    );
  }
}

class AppCard extends StatelessWidget {
  const AppCard({
    super.key,
    required this.child,
    this.onTap,
    this.padding = const EdgeInsets.all(24),
    this.color = AppColors.surface,
    this.radius = AppDimensions.cardRadius,
    this.border,
    this.clip = false,
  });

  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;
  final Color color;
  final double radius;
  final BorderSide? border;
  final bool clip;

  @override
  Widget build(BuildContext context) {
    final borderRadius = BorderRadius.circular(radius);
    final content = Ink(
      decoration: ShapeDecoration(
        color: color,
        shape: RoundedRectangleBorder(
          side: border ?? BorderSide.none,
          borderRadius: borderRadius,
        ),
        shadows: const [
          BoxShadow(
            color: Color(0x07000000),
            blurRadius: 4,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: SizedBox(
        width: double.infinity,
        child: Padding(padding: padding, child: child),
      ),
    );

    return Material(
      color: Colors.transparent,
      borderRadius: borderRadius,
      clipBehavior: clip ? Clip.antiAlias : Clip.none,
      child: onTap == null
          ? content
          : InkWell(onTap: onTap, borderRadius: borderRadius, child: content),
    );
  }
}

enum AppButtonVariant { primary, secondary, ghost, danger }

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.variant = AppButtonVariant.primary,
    this.height = 56,
    this.fullWidth = true,
  });

  final String label;
  final VoidCallback? onPressed;
  final String? icon;
  final AppButtonVariant variant;
  final double height;
  final bool fullWidth;

  @override
  Widget build(BuildContext context) {
    final colors = switch (variant) {
      AppButtonVariant.primary => (
        background: AppColors.primary,
        foreground: Colors.white,
      ),
      AppButtonVariant.secondary => (
        background: AppColors.primarySoft,
        foreground: AppColors.primaryAlt,
      ),
      AppButtonVariant.ghost => (
        background: AppColors.disabledSurface,
        foreground: AppColors.primary,
      ),
      AppButtonVariant.danger => (
        background: AppColors.dangerSoft,
        foreground: AppColors.danger,
      ),
    };

    final button = Material(
      color: colors.background,
      borderRadius: BorderRadius.circular(AppDimensions.buttonRadius),
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(AppDimensions.buttonRadius),
        child: SizedBox(
          height: height,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Center(
              child: Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Flexible(
                    child: Text(
                      label,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                      style: AppTextStyles.button.copyWith(
                        color: colors.foreground,
                        fontSize: height <= 50 ? 14 : 16,
                      ),
                    ),
                  ),
                  if (icon != null) ...[
                    const SizedBox(width: 8),
                    AppIcon(icon!, color: colors.foreground, size: 20),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );

    return fullWidth ? SizedBox(width: double.infinity, child: button) : button;
  }
}

class SectionTitle extends StatelessWidget {
  const SectionTitle(this.title, {super.key, this.subtitle});

  final String title;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: AppTextStyles.titleLarge),
        if (subtitle != null) ...[
          const SizedBox(height: 8),
          Text(subtitle!, style: AppTextStyles.bodyLarge),
        ],
      ],
    );
  }
}

class SearchCard extends StatelessWidget {
  const SearchCard({
    super.key,
    required this.placeholder,
    this.onTap,
    this.trailingIcon = 'mic',
  });

  final String placeholder;
  final VoidCallback? onTap;
  final String trailingIcon;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.all(16),
      radius: 18,
      child: Row(
        children: [
          const AppIcon('search', color: Color(0xFF807386)),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              placeholder,
              style: AppTextStyles.bodyLarge.copyWith(
                color: AppColors.text.withValues(alpha: 0.6),
              ),
            ),
          ),
          AppIcon(trailingIcon, color: AppColors.primary),
        ],
      ),
    );
  }
}

class ResponsiveGrid extends StatelessWidget {
  const ResponsiveGrid({
    super.key,
    required this.children,
    required this.metrics,
    this.minCardWidth = 260,
    this.maxColumns = 3,
    this.spacing = 16,
    this.allowMobileColumns = false,
  });

  final List<Widget> children;
  final ResponsiveMetrics metrics;
  final double minCardWidth;
  final int maxColumns;
  final double spacing;
  final bool allowMobileColumns;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = metrics.isMobile && !allowMobileColumns
            ? 1
            : ((constraints.maxWidth + spacing) / (minCardWidth + spacing))
                  .floor()
                  .clamp(1, maxColumns)
                  .toInt();
        final itemWidth =
            (constraints.maxWidth - spacing * (columns - 1)) / columns;
        return Wrap(
          spacing: spacing,
          runSpacing: spacing,
          children: [
            for (final child in children)
              SizedBox(width: itemWidth, child: child),
          ],
        );
      },
    );
  }
}

class AppIllustration extends StatelessWidget {
  const AppIllustration({
    super.key,
    this.icon = 'verified',
    this.asset,
    this.height = 180,
    this.label,
    this.fit = BoxFit.cover,
    this.alignment = Alignment.center,
    this.radius = 24,
  });

  final String icon;
  final String? asset;
  final double height;
  final String? label;
  final BoxFit fit;
  final Alignment alignment;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.mutedSurface,
        borderRadius: BorderRadius.circular(radius),
      ),
      clipBehavior: Clip.antiAlias,
      child: asset == null
          ? _IllustrationFallback(icon: icon, height: height, label: label)
          : Image.asset(
              asset!,
              width: double.infinity,
              height: height,
              fit: fit,
              alignment: alignment,
              errorBuilder: (context, error, stackTrace) =>
                  _IllustrationFallback(
                    icon: icon,
                    height: height,
                    label: label,
                  ),
            ),
    );
  }
}

class _IllustrationFallback extends StatelessWidget {
  const _IllustrationFallback({
    required this.icon,
    required this.height,
    this.label,
  });

  final String icon;
  final double height;
  final String? label;

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Container(
          width: height * 0.45,
          height: height * 0.45,
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(48),
          ),
          child: Center(child: AppIcon(icon, color: Colors.white, size: 36)),
        ),
        if (label != null)
          Positioned(
            left: 16,
            right: 16,
            bottom: 16,
            child: Text(
              label!,
              textAlign: TextAlign.center,
              style: AppTextStyles.bodyMedium,
            ),
          ),
      ],
    );
  }
}

class VerticalGap extends StatelessWidget {
  const VerticalGap(this.height, {super.key});

  final double height;

  @override
  Widget build(BuildContext context) => SizedBox(height: height);
}

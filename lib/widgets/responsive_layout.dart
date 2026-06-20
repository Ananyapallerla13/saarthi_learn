import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_dimensions.dart';
import 'navigation/app_bottom_navigation.dart';
import 'navigation/app_header.dart';
import 'navigation/app_section.dart';

export 'navigation/app_section.dart';
export 'navigation/navigation_helpers.dart';

class ResponsiveMetrics {
  const ResponsiveMetrics({
    required this.viewportWidth,
    required this.frameWidth,
    required this.isMobile,
    required this.isTablet,
    required this.isDesktop,
  });

  final double viewportWidth;
  final double frameWidth;
  final bool isMobile;
  final bool isTablet;
  final bool isDesktop;

  int columnsFor(double minimumCardWidth, {int max = 3}) {
    if (isMobile) {
      return 1;
    }
    final available = frameWidth - (AppDimensions.mobilePadding * 2);
    return (available / minimumCardWidth).floor().clamp(1, max).toInt();
  }
}

typedef ResponsiveBodyBuilder =
    Widget Function(BuildContext context, ResponsiveMetrics metrics);

class ResponsiveScaffold extends StatelessWidget {
  const ResponsiveScaffold({
    super.key,
    required this.title,
    required this.body,
    this.activeSection,
    this.showBack = false,
    this.showMic = false,
    this.showProfile = false,
    this.fallbackRoute,
    this.maxFrameWidth,
    this.headerIcon,
    this.headerSubtitle,
    this.showHeader = true,
    this.pageColor = AppColors.appBackground,
    this.headerTrailingLabel,
    this.onHeaderTrailingPressed,
  });

  final String title;
  final ResponsiveBodyBuilder body;
  final AppSection? activeSection;
  final bool showBack;
  final bool showMic;
  final bool showProfile;
  final String? fallbackRoute;
  final double? maxFrameWidth;
  final String? headerIcon;
  final String? headerSubtitle;
  final bool showHeader;
  final Color pageColor;
  final String? headerTrailingLabel;
  final VoidCallback? onHeaderTrailingPressed;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: AppColors.appBackground,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final viewportWidth = constraints.maxWidth;
          final isMobile = viewportWidth < AppBreakpoints.mobile;
          final isTablet =
              viewportWidth >= AppBreakpoints.mobile &&
              viewportWidth < AppBreakpoints.tablet;
          final frameWidth = isMobile
              ? math.min(viewportWidth, AppDimensions.mobileReferenceWidth)
              : maxFrameWidth == null
              ? viewportWidth
              : math.min(viewportWidth, maxFrameWidth!);
          final frameHeight = constraints.maxHeight;
          final shellColor = isMobile
              ? AppColors.chrome
              : AppColors.appBackground;
          final contentHorizontalPadding = isMobile
              ? AppDimensions.mobilePadding
              : isTablet
              ? 32.0
              : 48.0;
          final frameBorderRadius = BorderRadius.circular(
            isMobile ? AppDimensions.frameRadius : 0,
          );
          final frameSide = isMobile
              ? BorderSide(
                  width: 4,
                  strokeAlign: BorderSide.strokeAlignOutside,
                  color: Colors.black.withValues(alpha: 0.26),
                )
              : BorderSide.none;
          final metrics = ResponsiveMetrics(
            viewportWidth: viewportWidth,
            frameWidth: frameWidth,
            isMobile: isMobile,
            isTablet: isTablet,
            isDesktop: viewportWidth >= AppBreakpoints.tablet,
          );

          return DecoratedBox(
            decoration: BoxDecoration(color: shellColor),
            child: SafeArea(
              top: false,
              bottom: false,
              child: Align(
                alignment: Alignment.topCenter,
                child: SizedBox(
                  width: frameWidth,
                  height: frameHeight,
                  child: ClipRRect(
                    borderRadius: frameBorderRadius,
                    child: DecoratedBox(
                      decoration: ShapeDecoration(
                        color: pageColor,
                        shape: RoundedRectangleBorder(
                          side: frameSide,
                          borderRadius: frameBorderRadius,
                        ),
                      ),
                      child: Column(
                        children: [
                          if (showHeader)
                            AppHeader(
                              title: title,
                              subtitle: headerSubtitle,
                              icon: headerIcon,
                              showBack: showBack,
                              showMic: showMic,
                              showProfile: showProfile,
                              fallbackRoute: fallbackRoute,
                              trailingLabel: headerTrailingLabel,
                              onTrailingPressed: onHeaderTrailingPressed,
                            ),
                          Expanded(
                            child: CustomScrollView(
                              keyboardDismissBehavior:
                                  ScrollViewKeyboardDismissBehavior.onDrag,
                              slivers: [
                                SliverPadding(
                                  padding: EdgeInsets.fromLTRB(
                                    contentHorizontalPadding,
                                    24,
                                    contentHorizontalPadding,
                                    activeSection == null ? 32 : 24,
                                  ),
                                  sliver: SliverToBoxAdapter(
                                    child: body(context, metrics),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          if (activeSection != null)
                            AppBottomNavigation(activeSection: activeSection!),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

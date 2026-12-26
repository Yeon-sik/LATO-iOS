import 'package:flutter/material.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';

import 'journal_button.dart';

/// 공통 렌더링 정책: A25급 기기에서는 다중 패스 premium을 사용하지 않는다.
class AppGlassScope extends StatelessWidget {
  const AppGlassScope({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) => LiquidGlassWidgets.wrap(
    theme: const GlassThemeData.ios27(),
    adaptiveQuality: true,
    adaptiveConfig: const GlassAdaptiveScopeConfig(
      initialQuality: GlassQuality.standard,
      // 일시적인 탭 전환 비용으로 반사광이 사라지지 않도록 경량 품질을 유지한다.
      minQuality: GlassQuality.standard,
      maxQuality: GlassQuality.standard,
    ),
    respectSystemAccessibility: true,
    brightnessResolver: Theme.maybeBrightnessOf,
    child: child,
  );
}

/// Material의 알림/키보드 배치를 유지하고 GlassScaffold가 조작부를 합성한다.
class AppGlassScaffold extends StatelessWidget {
  const AppGlassScaffold({
    required this.body,
    this.appBar,
    this.bottomBar,
    this.bottomBarHeight,
    this.bottomNavigationBar,
    this.floatingActionButton,
    this.extendBody = false,
    this.extendBodyBehindBottomNavigationBar = false,
    super.key,
  });

  final Widget body;
  final Widget? appBar;
  final Widget? bottomBar;
  final double? bottomBarHeight;
  final Widget? bottomNavigationBar;
  final Widget? floatingActionButton;

  /// 본문이 상단바·하단바 뒤로 지나가게 한다. 본문은 MediaQuery 패딩으로 바 높이를 피한다.
  final bool extendBody;
  final bool extendBodyBehindBottomNavigationBar;

  @override
  Widget build(BuildContext context) => Scaffold(
    extendBody: extendBodyBehindBottomNavigationBar,
    bottomNavigationBar: bottomNavigationBar,
    floatingActionButton: floatingActionButton,
    body: GlassScaffold(
      appBar: appBar,
      appBarHeight: kToolbarHeight,
      bottomBar: bottomBar,
      bottomBarHeight: bottomBarHeight,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      statusBarStyle: GlassStatusBarStyle.auto,
      // 전체 화면 샘플링은 피한다. extendBody가 아니면 기존 콘텐츠 영역과 인셋을 유지한다.
      extendBody: extendBody,
      edgeFade: extendBody,
      // 기본 soft 페이드는 제목 높이에서 콘텐츠가 70% 비쳐 겹치므로 상단은 직접 가린다.
      topEdgeFade: false,
      bodyOverlays: extendBody && appBar != null
          ? [_TopScrollEdge(color: Theme.of(context).scaffoldBackgroundColor)]
          : null,
      contentAwareBrightness: false,
      enableBackgroundSampling: false,
      resizeToAvoidBottomInset: false,
      body: extendBody
          ? _extendedPadding(
              context,
              child: RepaintBoundary(
                child: IconTheme(
                  data: Theme.of(context).iconTheme,
                  child: body,
                ),
              ),
            )
          : Builder(
              builder: (bodyContext) => MediaQuery.removePadding(
                // The outer Scaffold adds the measured bottom bar height here.
                context: extendBodyBehindBottomNavigationBar
                    ? bodyContext
                    : context,
                removeTop: appBar != null,
                removeBottom:
                    bottomBar != null ||
                    (bottomNavigationBar != null &&
                        !extendBodyBehindBottomNavigationBar),
                child: RepaintBoundary(
                  child: IconTheme(
                    data: Theme.of(context).iconTheme,
                    child: body,
                  ),
                ),
              ),
            ),
    ),
  );

  Widget _extendedPadding(BuildContext context, {required Widget child}) {
    final media = MediaQuery.of(context);
    return MediaQuery(
      data: media.copyWith(
        padding: media.padding.copyWith(
          top: media.padding.top + (appBar == null ? 0 : kToolbarHeight),
          bottom:
              media.padding.bottom +
              (bottomBar == null ? 0 : bottomBarHeight ?? 60),
        ),
      ),
      child: child,
    );
  }
}

/// 상단바 줄은 배경색으로 덮고, 바 아래 짧은 구간에서만 콘텐츠를 드러낸다.
class _TopScrollEdge extends StatelessWidget {
  const _TopScrollEdge({required this.color});

  final Color color;

  static const _fadeExtent = 24.0;

  @override
  Widget build(BuildContext context) {
    final barBottom = MediaQuery.paddingOf(context).top + kToolbarHeight;
    final height = barBottom + _fadeExtent;
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      height: height,
      child: IgnorePointer(
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [color, color, color.withValues(alpha: 0)],
              stops: [0, (barBottom - 8) / height, 1],
            ),
          ),
        ),
      ),
    );
  }
}

/// 유리 표면 하나에 기존 Material 조작부를 올린다. 내부에 Glass를 중첩하지 않는다.
class AppGlassSurface extends StatelessWidget {
  const AppGlassSurface({
    required this.child,
    this.radius = 28,
    this.padding,
    super.key,
  });

  final Widget child;
  final double radius;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) => GlassContainer(
    shape: LiquidRoundedSuperellipse(borderRadius: radius),
    quality: GlassQuality.standard,
    useOwnLayer: true,
    padding: padding,
    child: Material(type: MaterialType.transparency, child: child),
  );
}

class AppGlassAppBar extends StatelessWidget {
  const AppGlassAppBar({
    required this.title,
    this.leading,
    this.actions,
    super.key,
  });

  final Widget title;
  final Widget? leading;
  final List<Widget>? actions;

  @override
  Widget build(BuildContext context) {
    final back =
        leading ??
        (ModalRoute.of(context)?.impliesAppBarDismissal == true
            ? JournalButton.back(context)
            : null);
    return GlassAppBar(
      toolbarHeight: kToolbarHeight,
      centerTitle: false,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      title: DefaultTextStyle(
        style: Theme.of(context).textTheme.titleLarge!,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        child: title,
      ),
      leading: back == null || JournalButtonTheme.maybeOf(context) != null
          ? back
          : AppGlassSurface(child: back),
      actions: actions == null || actions!.isEmpty
          ? null
          : [
              if (JournalButtonTheme.maybeOf(context) != null)
                ...actions!
              else
                AppGlassSurface(
                  child: IconTheme(
                    data:
                        Theme.of(context).appBarTheme.iconTheme ??
                        Theme.of(context).iconTheme,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: actions!,
                    ),
                  ),
                ),
            ],
    );
  }
}

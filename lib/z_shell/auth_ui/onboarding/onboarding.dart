import 'package:flutter/material.dart';
import 'package:zi_core/zi_core_io.dart';

import '../../z_shell_io.dart';

class OnboardingView extends StatefulWidget {
  final VoidCallback? onDone;

  const OnboardingView({super.key, this.onDone});

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<OnboardingView> {
  final PageController _controller = PageController();
  int _index = 0;

  int get _count => ShellData.onboarding.length;
  bool get _isFirst => _index == 0;
  bool get _isLast => _index == _count - 1;

  void _finish() {
    if (widget.onDone != null) {
      widget.onDone!();
      return;
    }
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginView()),
    );
  }

  void _next() {
    if (_isLast) {
      _finish();
    } else {
      _controller.nextPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeOutCubic,
      );
    }
  }

  void _back() {
    if (!_isFirst) {
      _controller.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOutCubic,
      );
    }
  }

  void _skip() {
    _controller.animateToPage(
      _count - 1,
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isWide = MediaQuery.sizeOf(context).width >= 600;
    final item = ShellData.onboarding[_index];

    return ZiScaffoldB(
      showPagePadding: false,
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              ZiColors.primary.withValues(alpha: 0.12),
              theme.scaffoldBackgroundColor,
            ],
          ),
        ),
        child: SafeArea(
          bottom: false,
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 600),
              child: Column(
                children: [
                  // ── Top Bar: Step pill + Skip ──────────────────────────────
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: isWide ? 28 : 20,
                      vertical: 12,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: ZiColors.primary.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            '${_index + 1} / $_count',
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: ZiColors.primary,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 36,
                          child: AnimatedOpacity(
                            opacity: _isLast ? 0 : 1,
                            duration: const Duration(milliseconds: 200),
                            child: IgnorePointer(
                              ignoring: _isLast,
                              child: ZiButtonBText(label: 'Skip', onTap: _skip),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // ── Swipeable Image Stage ─────────────────────────────────
                  Expanded(
                    flex: 5,
                    child: PageView.builder(
                      controller: _controller,
                      itemCount: _count,
                      onPageChanged: (i) => setState(() => _index = i),
                      itemBuilder: (_, i) {
                        final slide = ShellData.onboarding[i];
                        return Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: isWide ? 40 : 28,
                            vertical: 12,
                          ),
                          child: slide.image != null && slide.image!.isNotEmpty
                              ? Image.asset(slide.image!, fit: BoxFit.contain)
                              : Icon(
                                  Icons.auto_awesome,
                                  size: 120,
                                  color: ZiColors.primary,
                                ),
                        );
                      },
                    ),
                  ),

                  // ── Elevated Bottom Card Sheet ─────────────────────────────
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.fromLTRB(
                      isWide ? 32 : 24,
                      28,
                      isWide ? 32 : 24,
                      24 + MediaQuery.paddingOf(context).bottom,
                    ),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surface,
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(32),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.06),
                          blurRadius: 24,
                          offset: const Offset(0, -6),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Animated Title + Subtitle
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 260),
                          switchInCurve: Curves.easeOut,
                          switchOutCurve: Curves.easeIn,
                          transitionBuilder: (child, anim) => FadeTransition(
                            opacity: anim,
                            child: SlideTransition(
                              position: Tween<Offset>(
                                begin: const Offset(0, 0.12),
                                end: Offset.zero,
                              ).animate(anim),
                              child: child,
                            ),
                          ),
                          child: Column(
                            key: ValueKey(_index),
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                item.title,
                                textAlign: TextAlign.center,
                                style: theme.textTheme.headlineSmall?.copyWith(
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: -0.3,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Text(
                                item.info,
                                textAlign: TextAlign.center,
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: theme.colorScheme.onSurfaceVariant,
                                  height: 1.5,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 24),

                        // Progress Dots
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(
                            _count,
                            (i) => AnimatedContainer(
                              duration: const Duration(milliseconds: 280),
                              curve: Curves.easeOutCubic,
                              margin: const EdgeInsets.symmetric(horizontal: 4),
                              height: 7,
                              width: _index == i ? 28 : 7,
                              decoration: BoxDecoration(
                                color: _index == i
                                    ? ZiColors.primary
                                    : ZiColors.greyLight,
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 24),

                        // Action Controls: Back + Primary CTA
                        Row(
                          children: [
                            AnimatedContainer(
                              duration: const Duration(milliseconds: 220),
                              width: _isFirst ? 0 : 52,
                              margin: EdgeInsets.only(right: _isFirst ? 0 : 12),
                              child: _isFirst
                                  ? null
                                  : IconButton.outlined(
                                      onPressed: _back,
                                      icon: const Icon(
                                        Icons.arrow_back_rounded,
                                      ),
                                      style: IconButton.styleFrom(
                                        minimumSize: const Size(52, 52),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            14,
                                          ),
                                        ),
                                      ),
                                    ),
                            ),
                            Expanded(
                              child: SizedBox(
                                height: 52,
                                child: ZiButtonB(
                                  expand: true,
                                  label: _isLast ? 'Get Started' : 'Continue',
                                  action: _next,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:zi_core/zi_core_io.dart';

// import '../../z_shell_io.dart';

// class OnboardingView extends StatefulWidget {
//   final VoidCallback? onDone;

//   const OnboardingView({super.key, this.onDone});

//   @override
//   State<OnboardingView> createState() => _OnboardingViewState();
// }

// class _OnboardingViewState extends State<OnboardingView> {
//   final PageController _controller = PageController();
//   int _index = 0;

//   int get _count => ShellData.onboarding.length;
//   bool get _isFirst => _index == 0;
//   bool get _isLast => _index == _count - 1;

//   void _finish() {
//     if (widget.onDone != null) {
//       widget.onDone!();
//       return;
//     }
//     Navigator.pushReplacement(
//       context,
//       MaterialPageRoute(builder: (_) => const LoginView()),
//     );
//   }

//   void _next() {
//     if (_isLast) {
//       _finish();
//     } else {
//       _controller.nextPage(
//         duration: const Duration(milliseconds: 350),
//         curve: Curves.easeOutCubic,
//       );
//     }
//   }

//   void _back() {
//     if (!_isFirst) {
//       _controller.previousPage(
//         duration: const Duration(milliseconds: 300),
//         curve: Curves.easeOutCubic,
//       );
//     }
//   }

//   void _skip() {
//     _controller.animateToPage(
//       _count - 1,
//       duration: const Duration(milliseconds: 350),
//       curve: Curves.easeOutCubic,
//     );
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     final isWide = MediaQuery.sizeOf(context).width >= 600;
//     final item = ShellData.onboarding[_index];

//     return ZiScaffoldB(
//       body: Container(
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             begin: Alignment.topCenter,
//             end: Alignment.bottomCenter,
//             colors: [
//               ZiColors.primary.withValues(alpha: 0.12),
//               theme.scaffoldBackgroundColor,
//             ],
//           ),
//         ),
//         child: SafeArea(
//           bottom: false,
//           child: Center(
//             child: ConstrainedBox(
//               constraints: const BoxConstraints(maxWidth: 600),
//               child: Column(
//                 children: [
//                   // ── Top Bar: Step pill + Skip ──────────────────────────────
//                   Padding(
//                     padding: EdgeInsets.symmetric(
//                       horizontal: isWide ? 28 : 20,
//                       vertical: 12,
//                     ),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Container(
//                           padding: const EdgeInsets.symmetric(
//                             horizontal: 12,
//                             vertical: 6,
//                           ),
//                           decoration: BoxDecoration(
//                             color: ZiColors.primary.withValues(alpha: 0.12),
//                             borderRadius: BorderRadius.circular(20),
//                           ),
//                           child: Text(
//                             '${_index + 1} / $_count',
//                             style: theme.textTheme.labelMedium?.copyWith(
//                               color: ZiColors.primary,
//                               fontWeight: FontWeight.w700,
//                             ),
//                           ),
//                         ),
//                         SizedBox(
//                           height: 36,
//                           child: AnimatedOpacity(
//                             opacity: _isLast ? 0 : 1,
//                             duration: const Duration(milliseconds: 200),
//                             child: IgnorePointer(
//                               ignoring: _isLast,
//                               child: ZiButtonBText(label: 'Skip', onTap: _skip),
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),

//                   // ── Swipeable Image Stage ─────────────────────────────────
//                   Expanded(
//                     flex: 5,
//                     child: PageView.builder(
//                       controller: _controller,
//                       itemCount: _count,
//                       onPageChanged: (i) => setState(() => _index = i),
//                       itemBuilder: (_, i) {
//                         final slide = ShellData.onboarding[i];
//                         return Padding(
//                           padding: EdgeInsets.symmetric(
//                             horizontal: isWide ? 40 : 28,
//                             vertical: 12,
//                           ),
//                           child: slide.image != null && slide.image!.isNotEmpty
//                               ? Image.asset(slide.image!, fit: BoxFit.contain)
//                               : Icon(
//                                   Icons.auto_awesome,
//                                   size: 120,
//                                   color: ZiColors.primary,
//                                 ),
//                         );
//                       },
//                     ),
//                   ),

//                   // ── Elevated Bottom Card Sheet ─────────────────────────────
//                   Container(
//                     width: double.infinity,
//                     padding: EdgeInsets.fromLTRB(
//                       isWide ? 32 : 24,
//                       28,
//                       isWide ? 32 : 24,
//                       24 + MediaQuery.paddingOf(context).bottom,
//                     ),
//                     decoration: BoxDecoration(
//                       color: theme.colorScheme.surface,
//                       borderRadius: const BorderRadius.vertical(
//                         top: Radius.circular(32),
//                       ),
//                       boxShadow: [
//                         BoxShadow(
//                           color: Colors.black.withValues(alpha: 0.06),
//                           blurRadius: 24,
//                           offset: const Offset(0, -6),
//                         ),
//                       ],
//                     ),
//                     child: Column(
//                       mainAxisSize: MainAxisSize.min,
//                       children: [
//                         // Animated Title + Subtitle
//                         AnimatedSwitcher(
//                           duration: const Duration(milliseconds: 260),
//                           switchInCurve: Curves.easeOut,
//                           switchOutCurve: Curves.easeIn,
//                           transitionBuilder: (child, anim) => FadeTransition(
//                             opacity: anim,
//                             child: SlideTransition(
//                               position: Tween<Offset>(
//                                 begin: const Offset(0, 0.12),
//                                 end: Offset.zero,
//                               ).animate(anim),
//                               child: child,
//                             ),
//                           ),
//                           child: Column(
//                             key: ValueKey(_index),
//                             mainAxisSize: MainAxisSize.min,
//                             children: [
//                               Text(
//                                 item.title,
//                                 textAlign: TextAlign.center,
//                                 style: theme.textTheme.headlineSmall?.copyWith(
//                                   fontWeight: FontWeight.w800,
//                                   letterSpacing: -0.3,
//                                 ),
//                               ),
//                               const SizedBox(height: 10),
//                               Text(
//                                 item.info,
//                                 textAlign: TextAlign.center,
//                                 style: theme.textTheme.bodyMedium?.copyWith(
//                                   color: theme.colorScheme.onSurfaceVariant,
//                                   height: 1.5,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),

//                         const SizedBox(height: 24),

//                         // Progress Dots
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: List.generate(
//                             _count,
//                             (i) => AnimatedContainer(
//                               duration: const Duration(milliseconds: 280),
//                               curve: Curves.easeOutCubic,
//                               margin: const EdgeInsets.symmetric(horizontal: 4),
//                               height: 7,
//                               width: _index == i ? 28 : 7,
//                               decoration: BoxDecoration(
//                                 color: _index == i
//                                     ? ZiColors.primary
//                                     : ZiColors.greyLight,
//                                 borderRadius: BorderRadius.circular(10),
//                               ),
//                             ),
//                           ),
//                         ),

//                         const SizedBox(height: 24),

//                         // Action Controls: Back + Primary CTA
//                         Row(
//                           children: [
//                             AnimatedContainer(
//                               duration: const Duration(milliseconds: 220),
//                               width: _isFirst ? 0 : 52,
//                               margin: EdgeInsets.only(right: _isFirst ? 0 : 12),
//                               child: _isFirst
//                                   ? null
//                                   : IconButton.outlined(
//                                       onPressed: _back,
//                                       icon: const Icon(
//                                         Icons.arrow_back_rounded,
//                                       ),
//                                       style: IconButton.styleFrom(
//                                         minimumSize: const Size(52, 52),
//                                         shape: RoundedRectangleBorder(
//                                           borderRadius: BorderRadius.circular(
//                                             14,
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                             ),
//                             Expanded(
//                               child: SizedBox(
//                                 height: 52,
//                                 child: ZiButtonB(
//                                   expand: true,
//                                   label: _isLast ? 'Get Started' : 'Continue',
//                                   action: _next,
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:zi_core/zi_core_io.dart';

// import '../../z_shell_io.dart';

// enum OnboardingStyles { s1BottomRow, s2SkipNext }

// class OnboardingView extends StatefulWidget {
//   final OnboardingStyles styleType;

//   const OnboardingView({
//     super.key,
//     this.styleType = OnboardingStyles.s2SkipNext,
//   });

//   @override
//   State<OnboardingView> createState() => _OnboardingViewState();
// }

// class _OnboardingViewState extends State<OnboardingView> {
//   final PageController _controller = PageController();
//   int _index = 0;

//   int get _count => ShellData.onboarding.length;
//   bool get _isLast => _index == _count - 1;

//   void _next() {
//     if (_isLast) {
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(builder: (_) => LoginView()),
//       );
//     } else {
//       _controller.nextPage(
//         duration: const Duration(milliseconds: 300),
//         curve: Curves.easeOutCubic,
//       );
//     }
//   }

//   void _skip() {
//     _controller.animateToPage(
//       _count - 1,
//       duration: const Duration(milliseconds: 300),
//       curve: Curves.easeOutCubic,
//     );
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final isWide = MediaQuery.sizeOf(context).width >= 600;
//     // final horizontalPad = isWide ? 32.0 : 20.0;
//     final horizontalPad = 0.0;

//     return ZiScaffoldB(
//       body: SafeArea(
//         child: Center(
//           child: ConstrainedBox(
//             constraints: const BoxConstraints(maxWidth: 640),
//             child: Column(
//               children: [
//                 // Top bar (reserves constant height so content never jumps)
//                 SizedBox(
//                   height: 52,
//                   child: Padding(
//                     padding: EdgeInsets.symmetric(horizontal: horizontalPad),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.end,
//                       children: [
//                         if (widget.styleType == OnboardingStyles.s2SkipNext &&
//                             !_isLast)
//                           ZiButtonBText(label: 'Skip', onTap: _skip),
//                       ],
//                     ),
//                   ),
//                 ),

//                 // Main swipeable content
//                 Expanded(
//                   child: PageView.builder(
//                     controller: _controller,
//                     itemCount: _count,
//                     onPageChanged: (i) => setState(() => _index = i),
//                     itemBuilder: (_, i) => _buildPage(i, horizontalPad),
//                   ),
//                 ),

//                 // Pinned bottom actions
//                 Padding(
//                   padding: EdgeInsets.fromLTRB(
//                     horizontalPad,
//                     12,
//                     horizontalPad,
//                     0,
//                   ),
//                   child: widget.styleType == OnboardingStyles.s1BottomRow
//                       ? _buildBottomRowStyle()
//                       : _buildSkipNextStyle(),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildPage(int i, double horizontalPad) {
//     final item = ShellData.onboarding[i];

//     return Padding(
//       padding: EdgeInsets.symmetric(horizontal: horizontalPad),
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           if (item.image != null && item.image!.isNotEmpty)
//             Flexible(
//               flex: 3,
//               child: Padding(
//                 padding: const EdgeInsets.symmetric(vertical: 16),
//                 child: Image.asset(item.image!, fit: BoxFit.contain),
//               ),
//             ),
//           ziGap(16),
//           Flexible(
//             flex: 2,
//             child: SingleChildScrollView(
//               physics: const ClampingScrollPhysics(),
//               child: heroSectionContent(
//                 title: item.title,
//                 content: item.info,
//                 isTitle: true,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildBottomRowStyle() {
//     return Column(
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         _pageIndicator(),
//         ziGap(24),
//         Row(
//           children: [
//             if (!_isLast) ...[
//               Expanded(
//                 child: ZiButtonB(
//                   expand: true,
//                   variant: ZiButtonVariantB.secondary,
//                   label: 'Skip',
//                   action: _skip,
//                 ),
//               ),
//               const SizedBox(width: 12),
//             ],
//             Expanded(
//               flex: 2,
//               child: ZiButtonB(
//                 expand: true,
//                 label: _isLast ? 'Continue' : 'Next',
//                 action: _next,
//               ),
//             ),
//           ],
//         ),
//       ],
//     );
//   }

//   Widget _buildSkipNextStyle() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         _pageIndicator(),
//         AnimatedSwitcher(
//           duration: const Duration(milliseconds: 200),
//           child: ZiButtonB(
//             key: ValueKey(_isLast),
//             label: _isLast ? 'Get Started' : 'Next →',
//             variant: _isLast
//                 ? ZiButtonVariantB.primary
//                 : ZiButtonVariantB.outline,
//             action: _next,
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _pageIndicator() {
//     return Row(
//       mainAxisSize: MainAxisSize.min,
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: List.generate(
//         _count,
//         (i) => AnimatedContainer(
//           duration: const Duration(milliseconds: 250),
//           curve: Curves.easeOut,
//           margin: const EdgeInsets.symmetric(horizontal: 4),
//           height: 8,
//           width: _index == i ? 28 : 8,
//           decoration: BoxDecoration(
//             color: _index == i ? ZiColors.primary : ZiColors.greyLight,
//             borderRadius: BorderRadius.circular(ZiRadius.sm),
//           ),
//         ),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:zi_core/zi_core_io.dart';

// import '../../z_shell_io.dart';

// class OnboardingView extends StatefulWidget {
//   const OnboardingView({super.key});

//   @override
//   State<OnboardingView> createState() => _OnboardingViewState();
// }

// class _OnboardingViewState extends State<OnboardingView> {
//   final PageController _controller = PageController();
//   int _index = 0;
//   var styleType = OnboardingStyles.s2SkipNext;

//   void _next() {
//     if (_index == ShellData.onboarding.length - 1) {
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(builder: (context) => LoginView()),
//       );
//     } else {
//       _controller.nextPage(
//         duration: const Duration(milliseconds: 300),
//         curve: Curves.easeOut,
//       );
//     }
//   }

//   void _skip() {
//     _controller.animateToPage(
//       ShellData.onboarding.length - 1,
//       duration: const Duration(milliseconds: 300),
//       curve: Curves.easeOut,
//     );
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return ZiScaffoldB(
//       body: ListView(
//         children: [
//           if (styleType == OnboardingStyles.s1BottomRow) ziGap(30),
//           if (styleType == OnboardingStyles.s2SkipNext)
//             Align(
//               alignment: Alignment.centerRight,
//               child: _index != ShellData.onboarding.length - 1
//                   ? ZiButtonBText(label: 'Skip', onTap: _skip)
//                   : ziGap(48),
//             ),

//           // content
//           SizedBox(
//             height: MediaQuery.of(context).size.height * 0.4,
//             child: PageView.builder(
//               controller: _controller,
//               itemCount: ShellData.onboarding.length,
//               onPageChanged: (i) {
//                 setState(() => _index = i);
//               },
//               itemBuilder: (_, i) => _buildPage(i),
//             ),
//           ),
//           // Actions
//           // Action style 1
//           if (styleType == OnboardingStyles.s1BottomRow) ...{
//             // Indicators
//             _pageIndicator(),
//             ziGap(40),

//             /// Buttons
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 15),
//               child: Row(
//                 children: [
//                   if (_index != ShellData.onboarding.length - 1) ...{
//                     ZiButtonB(
//                       variant: ZiButtonVariantB.secondary,
//                       label: 'Skip',
//                       action: _skip,
//                     ),
//                     ziGap(10),
//                   },
//                   // ZiButtonBText(label: 'Skip', onTap: _skip),
//                   // const Spacer(),
//                   Expanded(
//                     flex: 2,
//                     child: ZiButtonB(
//                       expand: true,
//                       label: _index == ShellData.onboarding.length - 1
//                           ? 'Continue'
//                           : 'Next',
//                       action: _next,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           },
//           // Action style 2
//           if (styleType == OnboardingStyles.s2SkipNext)
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 15),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   _pageIndicator(),
//                   ZiButtonB(
//                     label: _index == ShellData.onboarding.length - 1
//                         ? 'Continue to App'
//                         : 'Next →',
//                     variant: _index == ShellData.onboarding.length - 1
//                         ? ZiButtonVariantB.primary
//                         : ZiButtonVariantB.outline,
//                     action: _next,
//                   ),
//                 ],
//               ),
//             ),
//         ],
//       ),
//     );
//   }

//   // Page UI
//   Widget _buildPage(int i) {
//     return SizedBox.expand(
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.start,
//         children: [
//           Image.asset(ShellData.onboarding[i].image!, height: 280),
//           ziGap(20),
//           heroSectionContent(
//             title: ShellData.onboarding[i].title,
//             content: ShellData.onboarding[i].info,
//             isTitle: true,
//           ),
//         ],
//       ),
//     );
//   }

//   // Indicator
//   Widget _pageIndicator() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: List.generate(
//         ShellData.onboarding.length,
//         (i) => AnimatedContainer(
//           duration: const Duration(milliseconds: 250),
//           margin: const EdgeInsets.symmetric(horizontal: 4),
//           height: 8,
//           width: _index == i ? 32 : 8,
//           decoration: BoxDecoration(
//             color: _index == i ? ZiColors.primary : ZiColors.greyLight,
//             borderRadius: BorderRadius.circular(ZiRadius.sm),
//           ),
//         ),
//       ),
//     );
//   }
// }

// enum OnboardingStyles { s1BottomRow, s2SkipNext }

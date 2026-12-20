// import 'package:flutter/material.dart';
// import 'package:url_launcher/url_launcher.dart';

// import 'package:zi_core/zi_core_io.dart';
// import '../app_shell_io.dart';

// class UpgradeDialog extends StatefulWidget {
//   final String currentPlan;

//   const UpgradeDialog({
//     super.key,
//     this.currentPlan = 'Free',
//   });

//   static Future<void> show(
//     BuildContext context, {
//     String currentPlan = 'Free',
//   }) {
//     return showDialog(
//       context: context,
//       barrierDismissible: true,
//       builder: (_) => UpgradeDialog(currentPlan: currentPlan),
//     );
//   }

//   @override
//   State<UpgradeDialog> createState() => _UpgradeDialogState();
// }

// class _UpgradeDialogState extends State<UpgradeDialog> {
//   int? selectedPlanIndex;

//   List<ShellPlan> get plans =>
//       ShellData.appPlans.plans ?? const <ShellPlan>[];

//   bool _isCurrentPlan(ShellPlan plan) {
//     return plan.name.trim().toLowerCase() ==
//         widget.currentPlan.trim().toLowerCase();
//   }

//   @override
//   void initState() {
//     super.initState();

//     final currentIndex = plans.indexWhere(_isCurrentPlan);

//     selectedPlanIndex =
//         currentIndex >= 0 ? currentIndex : (plans.isNotEmpty ? 0 : null);
//   }

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     final content = ShellData.appPlans;

//     return Dialog(
//       backgroundColor: Colors.transparent,
//       insetPadding: const EdgeInsets.symmetric(
//         horizontal: 16,
//         vertical: 24,
//       ),
//       child: ConstrainedBox(
//         constraints: BoxConstraints(
//           maxWidth: 480,
//           maxHeight: MediaQuery.of(context).size.height * 0.85,
//         ),
//         child: Container(
//           decoration: BoxDecoration(
//             color: theme.colorScheme.surface,
//             borderRadius: BorderRadius.circular(24),
//           ),
//           clipBehavior: Clip.antiAlias,
//           child: Column(
//             children: [
//               _buildHeader(content),

//               if (plans.isNotEmpty) ...[
//                 _buildPlanSelector(),
//                 Expanded(
//                   child: _buildSelectedPlan(),
//                 ),
//               ] else
//                 Expanded(child: _buildEmptyState()),

//               _buildFooter(),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildHeader(ShellContent content) {
//     final theme = Theme.of(context);

//     return Padding(
//       padding: const EdgeInsets.fromLTRB(20, 20, 12, 16),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   content.title,
//                   style: ZiTypoStyles.titleLg.copyWith(
//                     fontWeight: FontWeight.w900,
//                   ),
//                 ),
//                 const SizedBox(height: 6),
//                 Text(
//                   content.info,
//                   style: ZiTypoStyles.bodyMedium.copyWith(
//                     color: theme.colorScheme.onSurfaceVariant,
//                   ),
//                 ),
//                 if (content.description != null &&
//                     content.description!.trim().isNotEmpty) ...[
//                   const SizedBox(height: 7),
//                   Text(
//                     content.description!,
//                     style: ZiTypoStyles.bodySm.copyWith(
//                       color: theme.colorScheme.onSurfaceVariant,
//                     ),
//                   ),
//                 ],
//               ],
//             ),
//           ),
//           IconButton(
//             onPressed: () => Navigator.pop(context),
//             icon: const Icon(Icons.close_rounded),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildPlanSelector() {
//     final theme = Theme.of(context);
//     final primary = theme.colorScheme.primary;

//     return SizedBox(
//       height: 112,
//       child: ListView.separated(
//         padding: const EdgeInsets.symmetric(
//           horizontal: 16,
//           vertical: 8,
//         ),
//         scrollDirection: Axis.horizontal,
//         itemCount: plans.length,
//         separatorBuilder: (_, __) => const SizedBox(width: 10),
//         itemBuilder: (context, index) {
//           final plan = plans[index];
//           final selected = selectedPlanIndex == index;
//           final current = _isCurrentPlan(plan);

//           return GestureDetector(
//             onTap: () {
//               setState(() => selectedPlanIndex = index);
//             },
//             child: AnimatedContainer(
//               duration: const Duration(milliseconds: 200),
//               width: 132,
//               padding: const EdgeInsets.all(12),
//               decoration: BoxDecoration(
//                 color: selected
//                     ? primary
//                     : theme.colorScheme.surfaceContainerHighest
//                         .withValues(alpha: 0.45),
//                 borderRadius: BorderRadius.circular(16),
//                 border: Border.all(
//                   color: selected
//                       ? primary
//                       : theme.colorScheme.outlineVariant,
//                 ),
//               ),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Row(
//                     children: [
//                       Expanded(
//                         child: Text(
//                           plan.name,
//                           maxLines: 1,
//                           overflow: TextOverflow.ellipsis,
//                           style: ZiTypoStyles.titleSm.copyWith(
//                             color: selected
//                                 ? Colors.white
//                                 : theme.colorScheme.onSurface,
//                             fontWeight: FontWeight.w800,
//                           ),
//                         ),
//                       ),
//                       if (selected)
//                         const Icon(
//                           Icons.check_circle_rounded,
//                           color: Colors.white,
//                           size: 17,
//                         ),
//                     ],
//                   ),
//                   const SizedBox(height: 9),
//                   Text(
//                     plan.price,
//                     maxLines: 1,
//                     overflow: TextOverflow.ellipsis,
//                     style: ZiTypoStyles.titleMedium.copyWith(
//                       color: selected
//                           ? Colors.white
//                           : theme.colorScheme.onSurface,
//                       fontWeight: FontWeight.w900,
//                     ),
//                   ),
//                   const SizedBox(height: 4),
//                   Text(
//                     current
//                         ? 'Current plan'
//                         : plan.isPopular
//                             ? 'Popular choice'
//                             : plan.period ?? 'Plan',
//                     maxLines: 1,
//                     overflow: TextOverflow.ellipsis,
//                     style: ZiTypoStyles.tag.copyWith(
//                       color: selected
//                           ? Colors.white.withValues(alpha: 0.8)
//                           : theme.colorScheme.onSurfaceVariant,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }

//   Widget _buildSelectedPlan() {
//     final theme = Theme.of(context);
//     final primary = theme.colorScheme.primary;

//     if (selectedPlanIndex == null ||
//         selectedPlanIndex! < 0 ||
//         selectedPlanIndex! >= plans.length) {
//       return _buildEmptyState();
//     }

//     final plan = plans[selectedPlanIndex!];
//     final current = _isCurrentPlan(plan);

//     return SingleChildScrollView(
//       padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               Expanded(
//                 child: Text(
//                   plan.name,
//                   style: ZiTypoStyles.titleSm.copyWith(
//                     fontWeight: FontWeight.w900,
//                   ),
//                 ),
//               ),
//               if (current)
//                 _buildBadge('CURRENT PLAN', primary)
//               else if (plan.isPopular)
//                 _buildBadge('POPULAR', primary),
//             ],
//           ),

//           const SizedBox(height: 10),

//           Row(
//             crossAxisAlignment: CrossAxisAlignment.end,
//             children: [
//               Text(
//                 plan.price,
//                 style: ZiTypoStyles.titleLg.copyWith(
//                   color: primary,
//                   fontWeight: FontWeight.w900,
//                 ),
//               ),
//               if (plan.period != null &&
//                   plan.period!.trim().isNotEmpty)
//                 Padding(
//                   padding: const EdgeInsets.only(
//                     left: 7,
//                     bottom: 6,
//                   ),
//                   child: Text(
//                     '/ ${plan.period}',
//                     style: ZiTypoStyles.bodySm.copyWith(
//                       color: theme.colorScheme.onSurfaceVariant,
//                     ),
//                   ),
//                 ),
//             ],
//           ),

//           if (plan.description != null &&
//               plan.description!.trim().isNotEmpty) ...[
//             const SizedBox(height: 9),
//             Text(
//               plan.description!,
//               style: ZiTypoStyles.bodyMedium.copyWith(
//                 color: theme.colorScheme.onSurfaceVariant,
//               ),
//             ),
//           ],

//           const SizedBox(height: 22),

//           Row(
//             children: [
//               Text(
//                 'What is included',
//                 style: ZiTypoStyles.titleMedium.copyWith(
//                   fontWeight: FontWeight.w800,
//                 ),
//               ),
//               const Spacer(),
//               Text(
//                 '${plan.features.length} features',
//                 style: ZiTypoStyles.tag.copyWith(
//                   color: theme.colorScheme.onSurfaceVariant,
//                 ),
//               ),
//             ],
//           ),

//           const SizedBox(height: 12),

//           if (plan.features.isEmpty)
//             Text(
//               'Plan features will be announced soon.',
//               style: ZiTypoStyles.bodyMedium.copyWith(
//                 color: theme.colorScheme.onSurfaceVariant,
//               ),
//             )
//           else
//             ...plan.features.asMap().entries.map((entry) {
//               final index = entry.key;
//               final feature = entry.value;

//               return Container(
//                 margin: const EdgeInsets.only(bottom: 9),
//                 padding: const EdgeInsets.symmetric(
//                   horizontal: 13,
//                   vertical: 12,
//                 ),
//                 decoration: BoxDecoration(
//                   color: theme.colorScheme.surfaceContainerHighest
//                       .withValues(alpha: 0.38),
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: Row(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Container(
//                       width: 24,
//                       height: 24,
//                       alignment: Alignment.center,
//                       decoration: BoxDecoration(
//                         color: primary.withValues(alpha: 0.10),
//                         shape: BoxShape.circle,
//                       ),
//                       child: Text(
//                         '${index + 1}',
//                         style: ZiTypoStyles.tag.copyWith(
//                           color: primary,
//                           fontWeight: FontWeight.w800,
//                         ),
//                       ),
//                     ),
//                     const SizedBox(width: 11),
//                     Expanded(
//                       child: Padding(
//                         padding: const EdgeInsets.only(top: 3),
//                         child: Text(
//                           feature,
//                           style: ZiTypoStyles.bodySm,
//                         ),
//                       ),
//                     ),
//                     Icon(
//                       Icons.check_rounded,
//                       size: 19,
//                       color: primary,
//                     ),
//                   ],
//                 ),
//               );
//             }),
//         ],
//       ),
//     );
//   }

//   Widget _buildBadge(String label, Color color) {
//     return Container(
//       padding: const EdgeInsets.symmetric(
//         horizontal: 9,
//         vertical: 6,
//       ),
//       decoration: BoxDecoration(
//         color: color.withValues(alpha: 0.12),
//         borderRadius: BorderRadius.circular(20),
//       ),
//       child: Text(
//         label,
//         style: ZiTypoStyles.tag.copyWith(
//           color: color,
//           fontWeight: FontWeight.w900,
//         ),
//       ),
//     );
//   }

//   Widget _buildFooter() {
//     final hasSelection = selectedPlanIndex != null &&
//         selectedPlanIndex! >= 0 &&
//         selectedPlanIndex! < plans.length;

//     final selectedPlan =
//         hasSelection ? plans[selectedPlanIndex!] : null;

//     final isCurrent =
//         selectedPlan != null && _isCurrentPlan(selectedPlan);

//     return Container(
//       padding: const EdgeInsets.fromLTRB(18, 14, 18, 16),
//       decoration: BoxDecoration(
//         color: Theme.of(context).colorScheme.surface,
//         border: Border(
//           top: BorderSide(
//             color: Theme.of(context).colorScheme.outlineVariant,
//           ),
//         ),
//       ),
//       child: Column(
//         children: [
//           SizedBox(
//             width: double.infinity,
//             child: ZiButtonB(
//               label: selectedPlan == null
//                   ? 'Select a Plan'
//                   : isCurrent
//                       ? 'Current Plan'
//                       : selectedPlan.buttonLabel ??
//                           'Choose ${selectedPlan.name}',
//               expand: true,
//               disabled: selectedPlan == null || isCurrent,
//               action: selectedPlan == null || isCurrent
//                   ? null
//                   : () => _handleUpgrade(selectedPlan),
//             ),
//           ),
//           const SizedBox(height: 6),
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text('Maybe Later'),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildEmptyState() {
//     return Center(
//       child: Padding(
//         padding: const EdgeInsets.all(24),
//         child: Text(
//           'No subscription plans are available right now.',
//           textAlign: TextAlign.center,
//           style: ZiTypoStyles.bodyMedium,
//         ),
//       ),
//     );
//   }

//   Future<void> _handleUpgrade(ShellPlan plan) async {
//     final phone = _getSupportPhone();

//     if (phone.isEmpty) {
//       ZiFeedback.snackbar(
//         context,
//         message: 'Support phone number is not configured.',
//       );
//       return;
//     }

//     final appName = ShellData.appInfo.title;

//     final message = Uri.encodeComponent(
//       'Hi, I want to upgrade my $appName account '
//       'from ${widget.currentPlan} to ${plan.name} plan.',
//     );

//     final uri = Uri.parse('https://wa.me/$phone?text=$message');

//     try {
//       final canOpen = await canLaunchUrl(uri);

//       if (!canOpen) {
//         if (mounted) {
//           ZiFeedback.snackbar(
//             context,
//             message: 'Unable to open WhatsApp.',
//           );
//         }
//         return;
//       }

//       final opened = await launchUrl(
//         uri,
//         mode: LaunchMode.externalApplication,
//       );

//       if (opened && mounted) {
//         Navigator.pop(context);
//       }
//     } catch (_) {
//       if (mounted) {
//         ZiFeedback.snackbar(
//           context,
//           message: 'Something went wrong. Please try again.',
//         );
//       }
//     }
//   }

//   String _getSupportPhone() {
//     final items = ShellData.appContact.items ?? const <String>[];

//     for (final item in items) {
//       if (item.toLowerCase().startsWith('phone:')) {
//         return item
//             .substring(item.indexOf(':') + 1)
//             .replaceAll(RegExp(r'[^0-9]'), '');
//       }
//     }

//     return '';
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:url_launcher/url_launcher.dart';

// import 'package:zi_core/zi_core_io.dart';
// import '../app_shell_io.dart';

// class UpgradeDialog extends StatefulWidget {
//   final String currentPlan;

//   const UpgradeDialog({
//     super.key,
//     this.currentPlan = 'Free',
//   });

//   static Future<void> show(
//     BuildContext context, {
//     String currentPlan = 'Free',
//   }) {
//     return showDialog(
//       context: context,
//       barrierDismissible: true,
//       builder: (_) => UpgradeDialog(currentPlan: currentPlan),
//     );
//   }

//   @override
//   State<UpgradeDialog> createState() => _UpgradeDialogState();
// }

// class _UpgradeDialogState extends State<UpgradeDialog> {
//   int? selectedPlanIndex;

//   List<ShellPlan> get plans =>
//       ShellData.appPlans.plans ?? const <ShellPlan>[];

//   bool _isCurrentPlan(ShellPlan plan) =>
//       plan.name.trim().toLowerCase() ==
//       widget.currentPlan.trim().toLowerCase();

//   @override
//   void initState() {
//     super.initState();

//     final currentIndex = plans.indexWhere(_isCurrentPlan);

//     selectedPlanIndex =
//         currentIndex >= 0 ? currentIndex : (plans.isNotEmpty ? 0 : null);
//   }

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     final content = ShellData.appPlans;

//     return Dialog(
//       backgroundColor: Colors.transparent,
//       insetPadding: const EdgeInsets.symmetric(
//         horizontal: 16,
//         vertical: 24,
//       ),
//       child: ConstrainedBox(
//         constraints: BoxConstraints(
//           maxWidth: 480,
//           maxHeight: MediaQuery.of(context).size.height * 0.88,
//         ),
//         child: Container(
//           decoration: BoxDecoration(
//             color: theme.colorScheme.surface,
//             borderRadius: BorderRadius.circular(26),
//           ),
//           clipBehavior: Clip.antiAlias,
//           child: Column(
//             children: [
//               _buildPremiumHeader(content),

//               Expanded(
//                 child: plans.isEmpty
//                     ? _buildEmptyState()
//                     : ListView.builder(
//                         padding: const EdgeInsets.fromLTRB(16, 18, 16, 20),
//                         itemCount: plans.length,
//                         itemBuilder: (context, index) {
//                           return Padding(
//                             padding: const EdgeInsets.only(bottom: 14),
//                             child: _buildPremiumPlan(
//                               plans[index],
//                               index,
//                             ),
//                           );
//                         },
//                       ),
//               ),

//               _buildFooter(),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildPremiumHeader(ShellContent content) {
//     final theme = Theme.of(context);
//     final isDark = theme.brightness == Brightness.dark;

//     const navy = Color(0xFF14213D);
//     const navyLight = Color(0xFF263D63);

//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.fromLTRB(22, 22, 16, 24),
//       decoration: const BoxDecoration(
//         gradient: LinearGradient(
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//           colors: [navy, navyLight],
//         ),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               Container(
//                 width: 42,
//                 height: 42,
//                 decoration: BoxDecoration(
//                   color: Colors.white.withValues(alpha: 0.13),
//                   borderRadius: BorderRadius.circular(13),
//                   border: Border.all(
//                     color: Colors.white.withValues(alpha: 0.18),
//                   ),
//                 ),
//                 child: const Icon(
//                   Icons.workspace_premium_rounded,
//                   color: Color(0xFFFFD166),
//                   size: 24,
//                 ),
//               ),
//               const Spacer(),
//               IconButton(
//                 onPressed: () => Navigator.pop(context),
//                 icon: const Icon(
//                   Icons.close_rounded,
//                   color: Colors.white,
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 14),
//           Text(
//             content.title,
//             style: ZiTypoStyles.titleSm.copyWith(
//               color: Colors.white,
//               fontWeight: FontWeight.w900,
//             ),
//           ),
//           const SizedBox(height: 7),
//           Text(
//             content.info,
//             style: ZiTypoStyles.bodyMedium.copyWith(
//               color: Colors.white.withValues(alpha: 0.82),
//             ),
//           ),
//           if (content.description != null &&
//               content.description!.trim().isNotEmpty) ...[
//             const SizedBox(height: 9),
//             Text(
//               content.description!,
//               style: ZiTypoStyles.bodySm.copyWith(
//                 color: Colors.white.withValues(alpha: 0.68),
//               ),
//             ),
//           ],
//         ],
//       ),
//     );
//   }

//   Widget _buildPremiumPlan(ShellPlan plan, int index) {
//     final theme = Theme.of(context);
//     final selected = selectedPlanIndex == index;
//     final current = _isCurrentPlan(plan);

//     final primary = theme.colorScheme.primary;
//     final borderColor = selected
//         ? primary
//         : theme.colorScheme.outlineVariant;

//     return InkWell(
//       borderRadius: BorderRadius.circular(20),
//       onTap: () => setState(() => selectedPlanIndex = index),
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 220),
//         padding: const EdgeInsets.all(17),
//         decoration: BoxDecoration(
//           color: selected
//               ? primary.withValues(alpha: 0.045)
//               : theme.colorScheme.surface,
//           borderRadius: BorderRadius.circular(20),
//           border: Border.all(
//             color: borderColor,
//             width: selected ? 2 : 1,
//           ),
//           boxShadow: selected
//               ? [
//                   BoxShadow(
//                     color: primary.withValues(alpha: 0.08),
//                     blurRadius: 16,
//                     offset: const Offset(0, 5),
//                   ),
//                 ]
//               : [],
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Row(
//               children: [
//                 Expanded(
//                   child: Text(
//                     plan.name,
//                     style: ZiTypoStyles.titleLg.copyWith(
//                       fontWeight: FontWeight.w800,
//                     ),
//                   ),
//                 ),
//                 if (current)
//                   _buildTag('YOUR PLAN', primary)
//                 else if (plan.isPopular)
//                   _buildTag('MOST POPULAR', const Color(0xFFD99A20)),
//               ],
//             ),

//             const SizedBox(height: 12),

//             Row(
//               crossAxisAlignment: CrossAxisAlignment.end,
//               children: [
//                 Text(
//                   plan.price,
//                   style: ZiTypoStyles.titleMd.copyWith(
//                     fontWeight: FontWeight.w900,
//                     letterSpacing: -0.7,
//                     color: selected ? primary : null,
//                   ),
//                 ),
//                 if (plan.period != null &&
//                     plan.period!.trim().isNotEmpty)
//                   Padding(
//                     padding: const EdgeInsets.only(
//                       left: 7,
//                       bottom: 5,
//                     ),
//                     child: Text(
//                       plan.period!,
//                       style: ZiTypoStyles.bodySm.copyWith(
//                         color: theme.colorScheme.onSurfaceVariant,
//                       ),
//                     ),
//                   ),
//               ],
//             ),

//             if (plan.description != null &&
//                 plan.description!.trim().isNotEmpty) ...[
//               const SizedBox(height: 7),
//               Text(
//                 plan.description!,
//                 style: ZiTypoStyles.bodyMedium.copyWith(
//                   color: theme.colorScheme.onSurfaceVariant,
//                 ),
//               ),
//             ],

//             if (plan.features.isNotEmpty) ...[
//               const SizedBox(height: 15),
//               Container(
//                 padding: const EdgeInsets.all(13),
//                 decoration: BoxDecoration(
//                   color: theme.colorScheme.surfaceContainerHighest
//                       .withValues(alpha: 0.45),
//                   borderRadius: BorderRadius.circular(14),
//                 ),
//                 child: Column(
//                   children: plan.features.map((feature) {
//                     return Padding(
//                       padding: const EdgeInsets.symmetric(vertical: 5),
//                       child: Row(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Icon(
//                             Icons.verified_rounded,
//                             color: primary,
//                             size: 17,
//                           ),
//                           const SizedBox(width: 9),
//                           Expanded(
//                             child: Text(
//                               feature,
//                               style: ZiTypoStyles.bodySm,
//                             ),
//                           ),
//                         ],
//                       ),
//                     );
//                   }).toList(),
//                 ),
//               ),
//             ],

//             const SizedBox(height: 13),

//             Row(
//               children: [
//                 Icon(
//                   selected
//                       ? Icons.check_circle_rounded
//                       : Icons.circle_outlined,
//                   color: selected
//                       ? primary
//                       : theme.colorScheme.onSurfaceVariant,
//                   size: 19,
//                 ),
//                 const SizedBox(width: 7),
//                 Text(
//                   selected ? 'Selected plan' : 'Select this plan',
//                   style: ZiTypoStyles.tag.copyWith(
//                     color: selected
//                         ? primary
//                         : theme.colorScheme.onSurfaceVariant,
//                     fontWeight: FontWeight.w700,
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildTag(String label, Color color) {
//     return Container(
//       padding: const EdgeInsets.symmetric(
//         horizontal: 9,
//         vertical: 6,
//       ),
//       decoration: BoxDecoration(
//         color: color.withValues(alpha: 0.12),
//         borderRadius: BorderRadius.circular(30),
//       ),
//       child: Text(
//         label,
//         style: ZiTypoStyles.tag.copyWith(
//           color: color,
//           fontWeight: FontWeight.w900,
//         ),
//       ),
//     );
//   }

//   Widget _buildFooter() {
//     final theme = Theme.of(context);

//     final validIndex = selectedPlanIndex != null &&
//         selectedPlanIndex! >= 0 &&
//         selectedPlanIndex! < plans.length;

//     final selectedPlan =
//         validIndex ? plans[selectedPlanIndex!] : null;

//     final isCurrent =
//         selectedPlan != null && _isCurrentPlan(selectedPlan);

//     return Container(
//       padding: const EdgeInsets.fromLTRB(18, 15, 18, 17),
//       decoration: BoxDecoration(
//         color: theme.colorScheme.surface,
//         border: Border(
//           top: BorderSide(
//             color: theme.colorScheme.outlineVariant,
//           ),
//         ),
//       ),
//       child: Column(
//         children: [
//           SizedBox(
//             width: double.infinity,
//             child: ZiButtonB(
//               label: selectedPlan == null
//                   ? 'Select a Plan'
//                   : isCurrent
//                       ? 'Current Plan'
//                       : selectedPlan.buttonLabel ??
//                           'Upgrade to ${selectedPlan.name}',
//               expand: true,
//               disabled: selectedPlan == null || isCurrent,
//               action: selectedPlan == null || isCurrent
//                   ? null
//                   : () => _handleUpgrade(selectedPlan),
//             ),
//           ),
//           const SizedBox(height: 7),
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text('Maybe Later'),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildEmptyState() {
//     return Center(
//       child: Padding(
//         padding: const EdgeInsets.all(24),
//         child: Text(
//           'No subscription plans are available right now.',
//           textAlign: TextAlign.center,
//           style: ZiTypoStyles.bodyMedium,
//         ),
//       ),
//     );
//   }

//   Future<void> _handleUpgrade(ShellPlan plan) async {
//     final phone = _getSupportPhone();

//     if (phone.isEmpty) {
//       ZiFeedback.snackbar(
//         context,
//         message: 'Support phone number is not configured.',
//       );
//       return;
//     }

//     final appName = ShellData.appInfo.title;

//     final message = Uri.encodeComponent(
//       'Hi, I want to upgrade my $appName account '
//       'from ${widget.currentPlan} to ${plan.name} plan.',
//     );

//     final uri = Uri.parse('https://wa.me/$phone?text=$message');

//     try {
//       final canOpen = await canLaunchUrl(uri);

//       if (!canOpen) {
//         if (mounted) {
//           ZiFeedback.snackbar(
//             context,
//             message: 'Unable to open WhatsApp.',
//           );
//         }
//         return;
//       }

//       final opened = await launchUrl(
//         uri,
//         mode: LaunchMode.externalApplication,
//       );

//       if (opened && mounted) {
//         Navigator.pop(context);
//       }
//     } catch (_) {
//       if (mounted) {
//         ZiFeedback.snackbar(
//           context,
//           message: 'Something went wrong. Please try again.',
//         );
//       }
//     }
//   }

//   String _getSupportPhone() {
//     final items = ShellData.appContact.items ?? const <String>[];

//     for (final item in items) {
//       if (item.toLowerCase().startsWith('phone:')) {
//         return item
//             .substring(item.indexOf(':') + 1)
//             .replaceAll(RegExp(r'[^0-9]'), '');
//       }
//     }

//     return '';
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:url_launcher/url_launcher.dart';

// import 'package:zi_core/zi_core_io.dart';
// import '../app_shell_io.dart';

// class UpgradeDialog extends StatefulWidget {
//   final String currentPlan;

//   const UpgradeDialog({
//     super.key,
//     this.currentPlan = 'Free',
//   });

//   static Future<void> show(
//     BuildContext context, {
//     String currentPlan = 'Free',
//   }) {
//     return showDialog(
//       context: context,
//       barrierDismissible: true,
//       builder: (_) => UpgradeDialog(currentPlan: currentPlan),
//     );
//   }

//   @override
//   State<UpgradeDialog> createState() => _UpgradeDialogState();
// }

// class _UpgradeDialogState extends State<UpgradeDialog> {
//   int? selectedPlanIndex;

//   List<ShellPlan> get plans =>
//       ShellData.appPlans.plans ?? const <ShellPlan>[];

//   bool _isCurrentPlan(ShellPlan plan) {
//     return plan.name.trim().toLowerCase() ==
//         widget.currentPlan.trim().toLowerCase();
//   }

//   @override
//   void initState() {
//     super.initState();

//     final index = plans.indexWhere(_isCurrentPlan);

//     if (index >= 0) {
//       selectedPlanIndex = index;
//     } else if (plans.isNotEmpty) {
//       selectedPlanIndex = 0;
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final content = ShellData.appPlans;
//     final screenHeight = MediaQuery.of(context).size.height;

//     return Dialog(
//       backgroundColor: Colors.transparent,
//       insetPadding: const EdgeInsets.symmetric(
//         horizontal: 16,
//         vertical: 24,
//       ),
//       child: Container(
//         constraints: BoxConstraints(
//           maxWidth: 480,
//           maxHeight: screenHeight * 0.88,
//         ),
//         decoration: BoxDecoration(
//           color: Theme.of(context).colorScheme.surface,
//           borderRadius: BorderRadius.circular(24),
//         ),
//         clipBehavior: Clip.antiAlias,
//         child: Column(
//           children: [
//             _buildHeader(content),

//             Expanded(
//               child: plans.isEmpty
//                   ? _buildEmptyState()
//                   : ListView.separated(
//                       padding: const EdgeInsets.fromLTRB(16, 18, 16, 18),
//                       itemCount: plans.length,
//                       separatorBuilder: (_, __) =>
//                           const SizedBox(height: 14),
//                       itemBuilder: (context, index) {
//                         return _buildPlanCard(
//                           plan: plans[index],
//                           index: index,
//                         );
//                       },
//                     ),
//             ),

//             _buildFooter(),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildHeader(ShellContent content) {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.fromLTRB(22, 20, 16, 20),
//       decoration: BoxDecoration(
//         color: Theme.of(context).colorScheme.surfaceContainerHighest
//             .withValues(alpha: 0.45),
//       ),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   content.title,
//                   style: ZiTypoStyles.titleLg.copyWith(
//                     fontWeight: FontWeight.w800,
//                   ),
//                 ),
//                 const SizedBox(height: 6),
//                 Text(
//                   content.info,
//                   style: ZiTypoStyles.bodyMedium.copyWith(
//                     color: Theme.of(context).colorScheme.onSurfaceVariant,
//                   ),
//                 ),
//                 if (content.description != null &&
//                     content.description!.trim().isNotEmpty) ...[
//                   const SizedBox(height: 8),
//                   Text(
//                     content.description!,
//                     style: ZiTypoStyles.bodySm.copyWith(
//                       color: Theme.of(context).colorScheme.onSurfaceVariant,
//                     ),
//                   ),
//                 ],
//               ],
//             ),
//           ),
//           IconButton(
//             onPressed: () => Navigator.pop(context),
//             icon: const Icon(Icons.close_rounded),
//             tooltip: 'Close',
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildPlanCard({
//     required ShellPlan plan,
//     required int index,
//   }) {
//     final theme = Theme.of(context);
//     final selected = selectedPlanIndex == index;
//     final current = _isCurrentPlan(plan);

//     final accent = theme.colorScheme.primary;

//     return GestureDetector(
//       onTap: () {
//         setState(() => selectedPlanIndex = index);
//       },
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 220),
//         padding: const EdgeInsets.all(16),
//         decoration: BoxDecoration(
//           color: selected
//               ? accent.withValues(alpha: 0.055)
//               : theme.colorScheme.surface,
//           borderRadius: BorderRadius.circular(18),
//           border: Border.all(
//             color: selected
//                 ? accent
//                 : theme.colorScheme.outlineVariant,
//             width: selected ? 2 : 1,
//           ),
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Row(
//               children: [
//                 Expanded(
//                   child: Text(
//                     plan.name,
//                     style: ZiTypoStyles.titleMedium.copyWith(
//                       fontWeight: FontWeight.w800,
//                     ),
//                   ),
//                 ),
//                 if (current)
//                   _buildBadge('CURRENT', accent)
//                 else if (plan.isPopular)
//                   _buildBadge('POPULAR', accent),
//                 const SizedBox(width: 8),
//                 Icon(
//                   selected
//                       ? Icons.radio_button_checked
//                       : Icons.radio_button_off,
//                   color: selected
//                       ? accent
//                       : theme.colorScheme.onSurfaceVariant,
//                 ),
//               ],
//             ),

//             const SizedBox(height: 12),

//             Row(
//               crossAxisAlignment: CrossAxisAlignment.end,
//               children: [
//                 Text(
//                   plan.price,
//                   style: ZiTypoStyles.titleMd.copyWith(
//                     fontWeight: FontWeight.w900,
//                     color: selected ? accent : theme.colorScheme.onSurface,
//                   ),
//                 ),
//                 if (plan.period != null &&
//                     plan.period!.trim().isNotEmpty) ...[
//                   const SizedBox(width: 6),
//                   Padding(
//                     padding: const EdgeInsets.only(bottom: 5),
//                     child: Text(
//                       '/ ${plan.period}',
//                       style: ZiTypoStyles.bodySm.copyWith(
//                         color: theme.colorScheme.onSurfaceVariant,
//                       ),
//                     ),
//                   ),
//                 ],
//               ],
//             ),

//             if (plan.description != null &&
//                 plan.description!.trim().isNotEmpty) ...[
//               const SizedBox(height: 8),
//               Text(
//                 plan.description!,
//                 style: ZiTypoStyles.bodyMedium.copyWith(
//                   color: theme.colorScheme.onSurfaceVariant,
//                 ),
//               ),
//             ],

//             if (plan.features.isNotEmpty) ...[
//               const SizedBox(height: 14),
//               Divider(
//                 color: theme.colorScheme.outlineVariant,
//                 height: 1,
//               ),
//               const SizedBox(height: 12),
//               ...plan.features.map(
//                 (feature) => Padding(
//                   padding: const EdgeInsets.only(bottom: 9),
//                   child: Row(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Icon(
//                         Icons.check_circle_rounded,
//                         size: 17,
//                         color: accent,
//                       ),
//                       const SizedBox(width: 9),
//                       Expanded(
//                         child: Text(
//                           feature,
//                           style: ZiTypoStyles.bodySm,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ],
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildBadge(String label, Color color) {
//     return Container(
//       padding: const EdgeInsets.symmetric(
//         horizontal: 9,
//         vertical: 5,
//       ),
//       decoration: BoxDecoration(
//         color: color.withValues(alpha: 0.12),
//         borderRadius: BorderRadius.circular(20),
//       ),
//       child: Text(
//         label,
//         style: ZiTypoStyles.tag.copyWith(
//           color: color,
//           fontWeight: FontWeight.w800,
//         ),
//       ),
//     );
//   }

//   Widget _buildFooter() {
//     final theme = Theme.of(context);

//     final hasSelection = selectedPlanIndex != null &&
//         selectedPlanIndex! >= 0 &&
//         selectedPlanIndex! < plans.length;

//     final selectedPlan =
//         hasSelection ? plans[selectedPlanIndex!] : null;

//     final isCurrent = selectedPlan != null &&
//         _isCurrentPlan(selectedPlan);

//     return Container(
//       padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
//       decoration: BoxDecoration(
//         color: theme.colorScheme.surface,
//         border: Border(
//           top: BorderSide(
//             color: theme.colorScheme.outlineVariant,
//           ),
//         ),
//       ),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           SizedBox(
//             width: double.infinity,
//             child: ZiButtonB(
//               label: selectedPlan == null
//                   ? 'Select a Plan'
//                   : isCurrent
//                       ? 'Current Plan'
//                       : selectedPlan.buttonLabel ??
//                           'Choose ${selectedPlan.name}',
//               expand: true,
//               disabled: selectedPlan == null || isCurrent,
//               action: selectedPlan == null || isCurrent
//                   ? null
//                   : () => _handleUpgrade(selectedPlan),
//             ),
//           ),
//           const SizedBox(height: 8),
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text('Maybe Later'),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildEmptyState() {
//     return Center(
//       child: Padding(
//         padding: const EdgeInsets.all(24),
//         child: Text(
//           'No subscription plans are available right now.',
//           textAlign: TextAlign.center,
//           style: ZiTypoStyles.bodyMedium,
//         ),
//       ),
//     );
//   }

//   Future<void> _handleUpgrade(ShellPlan plan) async {
//     final phone = _getSupportPhone();

//     if (phone.isEmpty) {
//       ZiFeedback.snackbar(
//         context,
//         message: 'Support phone number is not configured.',
//       );
//       return;
//     }

//     final appName = ShellData.appInfo.title;

//     final message = Uri.encodeComponent(
//       'Hi, I want to upgrade my $appName account '
//       'from ${widget.currentPlan} to ${plan.name} plan.',
//     );

//     final uri = Uri.parse('https://wa.me/$phone?text=$message');

//     try {
//       final canOpen = await canLaunchUrl(uri);

//       if (!canOpen) {
//         if (mounted) {
//           ZiFeedback.snackbar(
//             context,
//             message: 'Unable to open WhatsApp.',
//           );
//         }
//         return;
//       }

//       await launchUrl(
//         uri,
//         mode: LaunchMode.externalApplication,
//       );

//       if (mounted) {
//         Navigator.pop(context);
//       }
//     } catch (_) {
//       if (mounted) {
//         ZiFeedback.snackbar(
//           context,
//           message: 'Something went wrong. Please try again.',
//         );
//       }
//     }
//   }

//   String _getSupportPhone() {
//     final items = ShellData.appContact.items ?? const <String>[];

//     for (final item in items) {
//       if (item.toLowerCase().startsWith('phone:')) {
//         return item
//             .substring(item.indexOf(':') + 1)
//             .replaceAll(RegExp(r'[^0-9]'), '');
//       }
//     }

//     return '';
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:zi_core/zi_core_io.dart';

// import '../app_shell_io.dart';

// typedef ShellPlanSelectedCallback = Future<void> Function(
//   BuildContext context,
//   ShellPlan plan,
// );

// class UpgradeDialog extends StatelessWidget {
//   final ShellContent? content;
//   final String? currentPlanName;
//   final ShellPlanSelectedCallback? onSelectPlan;

//   const UpgradeDialog({
//     super.key,
//     this.content,
//     this.currentPlanName,
//     this.onSelectPlan,
//   });

//   static Future<ShellPlan?> show(
//     BuildContext context, {
//     ShellContent? content,
//     String? currentPlanName,
//     ShellPlanSelectedCallback? onSelectPlan,
//   }) {
//     return showDialog<ShellPlan>(
//       context: context,
//       builder: (_) => UpgradeDialog(
//         content: content,
//         currentPlanName: currentPlanName,
//         onSelectPlan: onSelectPlan,
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final data = content ?? ShellData.appPlans;
//     final plans = data.plans ?? const <ShellPlan>[];
//     final theme = Theme.of(context);
//     final size = MediaQuery.sizeOf(context);

//     return Dialog(
//       insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//       child: ConstrainedBox(
//         constraints: BoxConstraints(
//           maxWidth: 460,
//           maxHeight: size.height * 0.82,
//         ),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             // ─── Header ───────────────────────────────────────
//             Padding(
//               padding: const EdgeInsets.fromLTRB(20, 18, 12, 12),
//               child: Row(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(data.title, style: theme.textTheme.titleLarge),
//                         if (data.info.trim().isNotEmpty) ...[
//                           const SizedBox(height: 4),
//                           Text(
//                             data.info,
//                             style: theme.textTheme.bodyMedium?.copyWith(
//                               color: theme.colorScheme.onSurfaceVariant,
//                             ),
//                           ),
//                         ],
//                       ],
//                     ),
//                   ),
//                   IconButton(
//                     tooltip: 'Close',
//                     onPressed: () => Navigator.of(context).pop(),
//                     icon: const Icon(Icons.close),
//                   ),
//                 ],
//               ),
//             ),
//             const Divider(height: 1),

//             // ─── Plans List ───────────────────────────────────
//             Flexible(
//               child: plans.isEmpty
//                   ? const Padding(
//                       padding: EdgeInsets.all(24),
//                       child: Text('No plans available right now.'),
//                     )
//                   : ListView.separated(
//                       shrinkWrap: true,
//                       padding: const EdgeInsets.all(16),
//                       itemCount: plans.length,
//                       separatorBuilder: (_, __) => const SizedBox(height: 12),
//                       itemBuilder: (context, index) {
//                         final plan = plans[index];
//                         final isCurrent = currentPlanName != null &&
//                             currentPlanName!.toLowerCase() ==
//                                 plan.name.toLowerCase();

//                         return _PlanTile(
//                           plan: plan,
//                           isCurrent: isCurrent,
//                           onSelect: () => _handleSelect(context, plan),
//                         );
//                       },
//                     ),
//             ),

//             // ─── Optional Footer ──────────────────────────────
//             if (data.description != null &&
//                 data.description!.trim().isNotEmpty) ...[
//               const Divider(height: 1),
//               Padding(
//                 padding: const EdgeInsets.fromLTRB(20, 10, 20, 14),
//                 child: Text(
//                   data.description!,
//                   textAlign: TextAlign.center,
//                   style: theme.textTheme.bodySmall?.copyWith(
//                     color: theme.colorScheme.onSurfaceVariant,
//                   ),
//                 ),
//               ),
//             ],
//           ],
//         ),
//       ),
//     );
//   }

//   Future<void> _handleSelect(BuildContext context, ShellPlan plan) async {
//     if (onSelectPlan != null) {
//       await onSelectPlan!(context, plan);
//       if (context.mounted) Navigator.of(context).pop(plan);
//       return;
//     }

//     Navigator.of(context).pop(plan);
//   }
// }

// class _PlanTile extends StatelessWidget {
//   final ShellPlan plan;
//   final bool isCurrent;
//   final VoidCallback onSelect;

//   const _PlanTile({
//     required this.plan,
//     required this.isCurrent,
//     required this.onSelect,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     final highlight = plan.isPopular;

//     return Container(
//       padding: const EdgeInsets.all(14),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(
//           color: highlight ? theme.colorScheme.primary : theme.dividerColor,
//           width: highlight ? 1.6 : 1,
//         ),
//         color: highlight
//             ? theme.colorScheme.primaryContainer.withValues(alpha: 0.16)
//             : null,
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               Expanded(
//                 child: Text(
//                   plan.name,
//                   style: theme.textTheme.titleMedium?.copyWith(
//                     fontWeight: FontWeight.w700,
//                   ),
//                 ),
//               ),
//               if (highlight)
//                 Container(
//                   padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
//                   decoration: BoxDecoration(
//                     color: theme.colorScheme.primary,
//                     borderRadius: BorderRadius.circular(99),
//                   ),
//                   child: Text(
//                     'Popular',
//                     style: theme.textTheme.labelSmall?.copyWith(
//                       color: theme.colorScheme.onPrimary,
//                     ),
//                   ),
//                 ),
//             ],
//           ),
//           const SizedBox(height: 4),
//           Row(
//             crossAxisAlignment: CrossAxisAlignment.baseline,
//             textBaseline: TextBaseline.alphabetic,
//             children: [
//               Text(
//                 plan.price,
//                 style: theme.textTheme.titleSmall?.copyWith(
//                   color: theme.colorScheme.primary,
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//               if (plan.period != null && plan.period!.trim().isNotEmpty) ...[
//                 const SizedBox(width: 6),
//                 Text(
//                   '/ ${plan.period!}',
//                   style: theme.textTheme.bodySmall,
//                 ),
//               ],
//             ],
//           ),
//           if (plan.description != null && plan.description!.trim().isNotEmpty) ...[
//             const SizedBox(height: 6),
//             Text(plan.description!, style: theme.textTheme.bodySmall),
//           ],
//           if (plan.features.isNotEmpty) ...[
//             const SizedBox(height: 10),
//             for (final feature in plan.features)
//               Padding(
//                 padding: const EdgeInsets.only(bottom: 4),
//                 child: Row(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Icon(
//                       Icons.check,
//                       size: 16,
//                       color: theme.colorScheme.primary,
//                     ),
//                     const SizedBox(width: 6),
//                     Expanded(
//                       child: Text(feature, style: theme.textTheme.bodySmall),
//                     ),
//                   ],
//                 ),
//               ),
//           ],
//           const SizedBox(height: 10),
//           SizedBox(
//             width: double.infinity,
//             child: ZiButtonB(
//               variant: highlight
//                   ? ZiButtonVariantB.primary
//                   : ZiButtonVariantB.outline,
//               action: isCurrent ? null : onSelect,
//               label: isCurrent ? 'Current Plan' : plan.buttonLabel,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:zi_core/zi_core_io.dart';
// import '../app_shell_io.dart';

// enum PlanType { free, standard, pro }

// class UpgradeDialog {
//   static void show(
//     BuildContext context, {
//     PlanType currentPlan = PlanType.free,
//   }) {
//     showDialog(
//       context: context,
//       barrierDismissible: true,
//       builder: (context) => _UpgradeDialogContent(currentPlan: currentPlan),
//     );
//   }
// }

// class _UpgradeDialogContent extends StatefulWidget {
//   final PlanType currentPlan;

//   const _UpgradeDialogContent({required this.currentPlan});

//   @override
//   State<_UpgradeDialogContent> createState() => _UpgradeDialogContentState();
// }

// class _UpgradeDialogContentState extends State<_UpgradeDialogContent> {
//   PlanType? selectedPlan;

//   @override
//   Widget build(BuildContext context) {
//     return Dialog(
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
//       child: Container(
//         constraints: const BoxConstraints(maxWidth: 540),
//         child: Stack(
//           children: [
//             Column(
//               // shrinkWrap: true,
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 _buildHeader(),
//                 Flexible(
//                   fit: FlexFit.loose,
//                   // it takcking full how i can make it take min heigh
//                   child: ListView(
//                     padding: const EdgeInsets.fromLTRB(10, 10, 10, 100),
//                     shrinkWrap: true,
//                     children: [
//                       _buildPlanCard(
//                         planType: PlanType.free,
//                         title: "Free",
//                         price: "\$0",
//                         period: "forever",
//                         tagline: "Perfect for personal use",
//                         features: [
//                           "10 personal projects",
//                           "3 phases per project",
//                           "Unlimited tasks",
//                         ],
//                       ),
//                       const SizedBox(height: 12),
//                       _buildPlanCard(
//                         planType: PlanType.standard,
//                         title: "Business",
//                         price: "\$19",
//                         period: "/month",
//                         tagline: "Great for small teams",
//                         isPopular: true,
//                         features: [
//                           "100 projects",
//                           "10 phases per project",
//                           "Unlimited tasks",
//                           "Team collaboration & sharing",
//                         ],
//                       ),
//                       const SizedBox(height: 12),
//                       _buildPlanCard(
//                         planType: PlanType.pro,
//                         title: "Premium",
//                         price: "\$49",
//                         period: "/month",
//                         tagline: "Built for power users & teams",
//                         features: [
//                           "1000 projects",
//                           "25 phases per project",
//                           "Unlimited tasks",
//                           "Advanced team collaboration",
//                         ],
//                       ),
//                       ziGap(12),
//                       _buildFeatureComparison(),
//                     ],
//                   ),
//                 ),
//                 // gapBox(10),
//               ],
//             ),
//             Positioned(
//               left: 0,
//               right: 0,
//               bottom: 0,
//               child: _buildFixedFooter(context),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // ─────────────────────────────────────────────

//   Widget _buildHeader() {
//     return Container(
//       padding: const EdgeInsets.only(bottom: 0, top: 16),
//       child: Column(
//         children: [
//           Container(
//             padding: const EdgeInsets.all(12),
//             decoration: BoxDecoration(
//               color: Colors.white,
//               shape: BoxShape.circle,
//               boxShadow: [
//                 BoxShadow(
//                   color: ZiColors.primary.withValues(alpha: 0.2),
//                   blurRadius: 12,
//                   offset: const Offset(0, 4),
//                 ),
//               ],
//             ),
//             child: Icon(
//               Icons.workspace_premium_rounded,
//               size: 36,
//               color: ZiColors.primary,
//             ),
//           ),
//           const SizedBox(height: 16),
//           // Text(
//           //   "Choose Your Plan",
//           //   style: ZiTypoStyles.titleLg.copyWith(
//           //     fontWeight: FontWeight.bold,
//           //     fontSize: 24,
//           //   ),
//           // ),
//           // const SizedBox(height: 8),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Icon(
//                 Icons.verified_user_outlined,
//                 size: 14,
//                 color: ZiColors.textSecondary,
//               ),
//               const SizedBox(width: 6),
//               Text(
//                 "30-day money-back guarantee",
//                 style: ZiTypoStyles.caption.copyWith(
//                   color: ZiColors.textSecondary,
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 6),
//           Text(
//             "Tap any plan to see all features",
//             style: ZiTypoStyles.bodyMd.copyWith(color: ZiColors.textDark),
//             textAlign: TextAlign.center,
//           ),

//           ziGap(2),
//           Divider(height: 2, thickness: 1, color: ZiColors.border),
//         ],
//       ),
//     );
//   }

//   Widget _buildPlanCard({
//     required PlanType planType,
//     required String title,
//     required String price,
//     required String period,
//     required String tagline,
//     required List<String> features,
//     bool isPopular = false,
//   }) {
//     final isSelected = selectedPlan == planType;
//     final isCurrent = widget.currentPlan == planType;
//     final isExpanded = isSelected;

//     return GestureDetector(
//       onTap: () {
//         setState(() {
//           selectedPlan = isSelected ? null : planType;
//         });
//       },
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 300),
//         curve: Curves.easeInOut,
//         decoration: BoxDecoration(
//           color:
//               isSelected
//                   ? ZiColors.primary.withValues(alpha: 0.08)
//                   : ZiColors.surface,
//           borderRadius: BorderRadius.circular(16),
//           border: Border.all(
//             color: isSelected ? ZiColors.primary : ZiColors.border,
//             width: isSelected ? 2 : 1,
//           ),
//           boxShadow:
//               isSelected
//                   ? [
//                     BoxShadow(
//                       color: ZiColors.primary.withValues(alpha: 0.15),
//                       blurRadius: 12,
//                       offset: const Offset(0, 4),
//                     ),
//                   ]
//                   : null,
//         ),
//         child: Column(
//           children: [
//             Padding(
//               padding: const EdgeInsets.all(16),
//               child: Row(
//                 children: [
//                   // Plan Icon
//                   // AnimatedContainer(
//                   //   duration: const Duration(milliseconds: 200),
//                   //   width: 48,
//                   //   height: 48,
//                   //   decoration: BoxDecoration(
//                   //     color:
//                   //         isSelected
//                   //             ? ZiColors.primary
//                   //             : ZiColors.primary.withValues(alpha: 0.1),
//                   //     borderRadius: BorderRadius.circular(12),
//                   //   ),
//                   //   child: Icon(
//                   //     isSelected
//                   //         ? Icons.check_circle_rounded
//                   //         : _getPlanIcon(planType),
//                   //     color: isSelected ? Colors.white : ZiColors.primary,
//                   //     size: 28,
//                   //   ),
//                   // ),
//                   // const SizedBox(width: 16),
//                   // Plan Info
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Row(
//                           children: [
//                             Text(
//                               title,
//                               style: ZiTypoStyles.titleMd.copyWith(
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                             if (isCurrent) ...[
//                               const SizedBox(width: 8),
//                               Container(
//                                 padding: const EdgeInsets.symmetric(
//                                   horizontal: 8,
//                                   vertical: 3,
//                                 ),
//                                 decoration: BoxDecoration(
//                                   color: ZiColors.success.withValues(
//                                     alpha: 0.15,
//                                   ),
//                                   borderRadius: BorderRadius.circular(12),
//                                   border: Border.all(
//                                     color: ZiColors.success.withValues(
//                                       alpha: 0.3,
//                                     ),
//                                   ),
//                                 ),
//                                 child: Text(
//                                   "ACTIVE",
//                                   style: ZiTypoStyles.caption.copyWith(
//                                     color: ZiColors.success,
//                                     fontWeight: FontWeight.bold,
//                                     fontSize: 9,
//                                   ),
//                                 ),
//                               ),
//                             ],
//                             if (isPopular) ...[
//                               const SizedBox(width: 8),
//                               Container(
//                                 padding: const EdgeInsets.symmetric(
//                                   horizontal: 8,
//                                   vertical: 3,
//                                 ),
//                                 decoration: BoxDecoration(
//                                   gradient: LinearGradient(
//                                     colors: [
//                                       ZiColors.primary,
//                                       ZiColors.primary.withValues(alpha: 0.8),
//                                     ],
//                                   ),
//                                   borderRadius: BorderRadius.circular(12),
//                                 ),
//                                 child: Row(
//                                   children: [
//                                     Icon(
//                                       Icons.star_rounded,
//                                       size: 12,
//                                       color: Colors.white,
//                                     ),
//                                     const SizedBox(width: 4),
//                                     Text(
//                                       "POPULAR",
//                                       style: ZiTypoStyles.caption.copyWith(
//                                         color: Colors.white,
//                                         fontWeight: FontWeight.bold,
//                                         fontSize: 9,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ],
//                             if (!isPopular && !isCurrent) ...[
//                               const SizedBox(width: 8),
//                               Container(
//                                 padding: const EdgeInsets.symmetric(
//                                   horizontal: 8,
//                                   vertical: 3,
//                                 ),
//                                 decoration: BoxDecoration(
//                                   gradient: ZiColors.gradientLR,
//                                   borderRadius: BorderRadius.circular(12),
//                                 ),
//                                 child: Row(
//                                   children: [
//                                     Icon(
//                                       Icons.star_rounded,
//                                       size: 12,
//                                       color: Colors.white,
//                                     ),
//                                     const SizedBox(width: 4),
//                                     Text(
//                                       "Pro",
//                                       style: ZiTypoStyles.caption.copyWith(
//                                         color: Colors.white,
//                                         fontWeight: FontWeight.bold,
//                                         fontSize: 9,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ],
//                           ],
//                         ),
//                         const SizedBox(height: 2),
//                         Text(
//                           tagline,
//                           style: ZiTypoStyles.caption.copyWith(
//                             color: ZiColors.textSecondary,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   // Price & Expand Indicator
//                   Column(
//                     // crossAxisAlignment: CrossAxisAlignment.end,
//                     children: [
//                       Text(
//                         price,
//                         style: ZiTypoStyles.titleLg.copyWith(
//                           fontWeight: FontWeight.bold,
//                           color: ZiColors.primary,
//                           fontSize: 24,
//                         ),
//                       ),
//                       Text(
//                         period,
//                         style: ZiTypoStyles.caption.copyWith(
//                           color: ZiColors.textSecondary,
//                         ),
//                       ),
//                       // const SizedBox(height: 4),
//                       // AnimatedRotation(
//                       //   turns: isExpanded ? 0.5 : 0,
//                       //   duration: const Duration(milliseconds: 300),
//                       //   child: Icon(
//                       //     Icons.keyboard_arrow_down_rounded,
//                       //     color: ZiColors.primary,
//                       //     size: 20,
//                       //   ),
//                       // ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//             // Expandable Features List
//             AnimatedCrossFade(
//               firstChild: const SizedBox.shrink(),
//               secondChild: Container(
//                 decoration: BoxDecoration(
//                   color: Colors.white.withValues(alpha: 0.5),
//                   borderRadius: const BorderRadius.only(
//                     bottomLeft: Radius.circular(14),
//                     bottomRight: Radius.circular(14),
//                   ),
//                 ),
//                 padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Divider(color: ZiColors.border),
//                     const SizedBox(height: 8),
//                     ...features.map(
//                       (feature) => Padding(
//                         padding: const EdgeInsets.only(bottom: 10),
//                         child: Row(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Icon(
//                               Icons.check_circle,
//                               size: 18,
//                               color: ZiColors.success,
//                             ),
//                             const SizedBox(width: 12),
//                             Expanded(
//                               child: Text(
//                                 feature,
//                                 style: ZiTypoStyles.bodyMd.copyWith(
//                                   height: 1.4,
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               crossFadeState:
//                   isExpanded
//                       ? CrossFadeState.showSecond
//                       : CrossFadeState.showFirst,
//               duration: const Duration(milliseconds: 300),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildFixedFooter(BuildContext context) {
//     final canUpgrade =
//         selectedPlan != null && selectedPlan != widget.currentPlan;
//     final planName = selectedPlan != null ? _getPlanName(selectedPlan!) : "";

//     return Container(
//       padding: const EdgeInsets.all(10),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: const BorderRadius.only(
//           bottomLeft: Radius.circular(20),
//           bottomRight: Radius.circular(20),
//         ),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withValues(alpha: 0.08),
//             blurRadius: 12,
//             offset: const Offset(0, -4),
//           ),
//         ],
//       ),
//       child: Column(
//         children: [
//           // if (!canUpgrade && selectedPlan != null)
//           // Container(
//           //   padding: const EdgeInsets.all(12),
//           //   margin: const EdgeInsets.only(bottom: 12),
//           //   decoration: BoxDecoration(
//           //     color: ZiColors.success.withValues(alpha: 0.1),
//           //     borderRadius: BorderRadius.circular(8),
//           //     border: Border.all(
//           //       color: ZiColors.success.withValues(alpha: 0.3),
//           //     ),
//           //   ),
//           //   child: Row(
//           //     children: [
//           //       Icon(Icons.check_circle, size: 18, color: ZiColors.success),
//           //       const SizedBox(width: 12),
//           //       Expanded(
//           //         child: Text(
//           //           "You're already on this plan",
//           //           style: ZiTypoStyles.caption.copyWith(
//           //             color: ZiColors.success,
//           //             fontWeight: FontWeight.w600,
//           //           ),
//           //         ),
//           //       ),
//           //     ],
//           //   ),
//           // ),
//           Row(
//             children: [
//               Expanded(
//                 child: ZiButtonB(
//                   label: "Cancel",
//                   variant: ZiButtonVariantB.outline,
//                   action: () => Navigator.pop(context),
//                 ),
//               ),
//               const SizedBox(width: 12),
//               Expanded(
//                 flex: 2,
//                 child: ZiButtonB(
//                   label:
//                       canUpgrade
//                           ? "Upgrade to $planName"
//                           : selectedPlan != null
//                           ? "Current Plan"
//                           : "Select a Plan",
//                   disabled: !canUpgrade,
//                   action:
//                       canUpgrade
//                           ? () => _handleUpgrade(context, planName)
//                           : null,
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }

//   // ─────────────────────────────────────────────

//   // IconData _getPlanIcon(PlanType plan) {
//   //   switch (plan) {
//   //     case PlanType.free:
//   //       return Icons.favorite;
//   //     case PlanType.standard:
//   //       return Icons.groups_rounded;
//   //     case PlanType.pro:
//   //       return Icons.rocket_launch_rounded;
//   //   }
//   // }

//   String _getPlanName(PlanType plan) {
//     switch (plan) {
//       case PlanType.free:
//         return "Free";
//       case PlanType.standard:
//         return "Standard";
//       case PlanType.pro:
//         return "Business";
//     }
//   }

//   Future<void> _handleUpgrade(BuildContext context, String planName) async {
//     Navigator.pop(context);
//     final phoneNumber = "923424264494";
//     final message = "Hi, I want to upgrade my *${ShellData.appInfo.title}* account from ${_getPlanName(widget.currentPlan)} to $planName plan.";
//     final encodedMessage = Uri.encodeComponent(message);
//     final whatsappUrl = "https://api.whatsapp.com/send/?phone=$phoneNumber&text=$encodedMessage&type=phone_number&app_absent=0";
//     try {
//       final uri = Uri.parse(whatsappUrl);
//       if (await canLaunchUrl(uri)) {
//         await launchUrl(uri, mode: LaunchMode.externalApplication);
//       } else {
//         if (!context.mounted) return;
//         ZiFeedback.snackbar(
//           context,
//           message: "Could not open WhatsApp. Please install WhatsApp first.",
//         );
//       }
//     } catch (e) {
//       if (!context.mounted) return;
//       ZiFeedback.snackbar(
//         context,
//         message: "Failed to open WhatsApp. Please try again.",
//       );
//     }
//   }

//   Widget _buildFeatureComparison() {
//     return Container(
//       // margin: const EdgeInsets.symmetric(horizontal: 20),
//       padding: const EdgeInsets.all(10),
//       decoration: BoxDecoration(
//         color: ZiColors.surface,
//         // gradient: LinearGradient(
//         //   colors: [
//         //     ZiColors.info.withValues(alpha: 0.08),
//         //     ZiColors.info.withValues(alpha: 0.03),
//         //   ],
//         // ),
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(color: ZiColors.info.withValues(alpha: 0.2)),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               Icon(
//                 Icons.compare_arrows_rounded,
//                 size: 20,
//                 color: ZiColors.primary,
//               ),
//               const SizedBox(width: 8),
//               Text(
//                 "Quick Comparison",
//                 style: ZiTypoStyles.titleSm.copyWith(
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 12),
//           _comparisonRow("Projects", "10", "100", "1000"),
//           _comparisonRow("Phases", "3", "10", "25"),
//           _comparisonRow("Team Sharing", "—", "✓", "✓"),
//           _comparisonRow("Offline Mode", "—", "✓", "✓"),
//           _comparisonRow("Team Chat", "—", "—", "✓"),
//           _comparisonRow("Task Comments", "—", "—", "✓"),
//         ],
//       ),
//     );
//   }

//   Widget _comparisonRow(
//     String feature,
//     String free,
//     String standard,
//     String pro,
//   ) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 6),
//       child: Row(
//         children: [
//           SizedBox(
//             width: 110,
//             child: Text(
//               feature,
//               style: ZiTypoStyles.caption.copyWith(
//                 color: ZiColors.textSecondary,
//               ),
//             ),
//           ),
//           Expanded(
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceAround,
//               children: [
//                 _comparisonCell(free, PlanType.free),
//                 _comparisonCell(standard, PlanType.standard),
//                 _comparisonCell(pro, PlanType.pro),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _comparisonCell(String value, PlanType planType) {
//     final isSelected = selectedPlan == planType;
//     return Container(
//       width: 40,
//       alignment: Alignment.center,
//       child: Text(
//         value,
//         style: ZiTypoStyles.caption.copyWith(
//           fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
//           color: isSelected ? ZiColors.primary : ZiColors.textDark,
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:zi_core/zi_core_io.dart';

import '../z_shell_io.dart';

class UpgradeDialog extends StatefulWidget {
  final String currentPlan;

  const UpgradeDialog({super.key, this.currentPlan = 'Free'});

  static Future<void> show(
    BuildContext context, {
    String currentPlan = 'Free',
  }) {
    return showDialog<void>(
      context: context,
      barrierDismissible: true,
      builder: (_) => UpgradeDialog(currentPlan: currentPlan),
    );
  }

  @override
  State<UpgradeDialog> createState() => _UpgradeDialogState();
}

class _UpgradeDialogState extends State<UpgradeDialog> {
  int? _selectedIndex;

  List<ShellPlan> get _plans => ShellData.appPlans.plans ?? const [];

  ShellPlan? get _selectedPlan {
    final i = _selectedIndex;
    return (i != null && i >= 0 && i < _plans.length) ? _plans[i] : null;
  }

  bool _isCurrent(ShellPlan plan) =>
      plan.name.trim().toLowerCase() == widget.currentPlan.trim().toLowerCase();

  @override
  void initState() {
    super.initState();
    final i = _plans.indexWhere(_isCurrent);
    _selectedIndex = i >= 0 ? i : (_plans.isNotEmpty ? 0 : null);
  }

  @override
  Widget build(BuildContext context) {
    final content = ShellData.appPlans;
    final maxH = MediaQuery.sizeOf(context).height * 0.88;

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: 540, maxHeight: maxH),
        child: Container(
          decoration: BoxDecoration(
            color: ZiColors.surface,
            borderRadius: BorderRadius.circular(20),
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _header(content),
              Flexible(
                child: _plans.isEmpty
                    ? const Padding(
                        padding: EdgeInsets.all(28),
                        child: Text(
                          'No subscription plans are available right now.',
                        ),
                      )
                    : ListView.separated(
                        shrinkWrap: true,
                        padding: const EdgeInsets.fromLTRB(10, 12, 10, 16),
                        itemCount: _plans.length,
                        // ignore: unnecessary_underscores
                        separatorBuilder: (_, __) => const SizedBox(height: 12),
                        itemBuilder: (_, i) => _planCard(_plans[i], i),
                      ),
              ),
              _footer(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _header(ShellContent content) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 16, 10, 12),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(9),
                decoration: BoxDecoration(
                  color: ZiColors.primary.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.workspace_premium_rounded,
                  size: 24,
                  color: ZiColors.primary,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  content.title,
                  style: ZiTypoStyles.titleLg.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              // _badge('PRO', ZiColors.primary),
              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.close_rounded),
                tooltip: 'Close',
              ),
            ],
          ),
          if (content.description != null &&
              content.description!.trim().isNotEmpty) ...[
            const SizedBox(height: 6),
            Text(
              content.description!,
              style: ZiTypoStyles.caption.copyWith(
                color: ZiColors.textSecondary,
              ),
            ),
          ],
          const SizedBox(height: 12),
          Divider(height: 1, color: ZiColors.border),
        ],
      ),
    );
  }

  Widget _planCard(ShellPlan plan, int index) {
    final selected = _selectedIndex == index;
    final current = _isCurrent(plan);

    return GestureDetector(
      onTap: () => setState(() => _selectedIndex = index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          color: selected
              ? ZiColors.primary.withValues(alpha: 0.07)
              : ZiColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: selected ? ZiColors.primary : ZiColors.border,
            width: selected ? 1 : 1,
          ),
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(15),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Wrap(
                          spacing: 7,
                          runSpacing: 6,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            Text(
                              plan.name,
                              style: ZiTypoStyles.titleMd.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            if (current)
                              _badge('ACTIVE', ZiColors.success)
                            else if (plan.isPopular)
                              _badge('POPULAR', ZiColors.primary),
                          ],
                        ),
                        if (plan.description != null &&
                            plan.description!.trim().isNotEmpty) ...[
                          const SizedBox(height: 5),
                          Text(
                            plan.description!,
                            style: ZiTypoStyles.caption.copyWith(
                              color: ZiColors.textSecondary,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        plan.price,
                        style: ZiTypoStyles.titleLg.copyWith(
                          fontWeight: FontWeight.bold,
                          color: ZiColors.primary,
                          fontSize: 22,
                        ),
                      ),
                      if (plan.period != null && plan.period!.trim().isNotEmpty)
                        Text(
                          plan.period!,
                          style: ZiTypoStyles.caption.copyWith(
                            color: ZiColors.textSecondary,
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
            AnimatedCrossFade(
              firstChild: const SizedBox.shrink(),
              secondChild: _features(plan),
              crossFadeState: selected
                  ? CrossFadeState.showSecond
                  : CrossFadeState.showFirst,
              duration: const Duration(milliseconds: 200),
            ),
          ],
        ),
      ),
    );
  }

  Widget _features(ShellPlan plan) {
    if (plan.features.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
      child: Column(
        children: [
          Divider(color: ZiColors.border),
          const SizedBox(height: 8),
          for (final f in plan.features)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.verified,
                    // Icons.verified_rounded,
                    // Icons.check_circle_outline_rounded,
                    size: 18,
                    color: ZiColors.primary,
                  ),
                  const SizedBox(width: 10),
                  Expanded(child: Text(f, style: ZiTypoStyles.bodyMd)),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _badge(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.13),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.25)),
      ),
      child: Text(
        label,
        style: ZiTypoStyles.caption.copyWith(
          color: color,
          fontWeight: FontWeight.bold,
          fontSize: 9,
        ),
      ),
    );
  }

  Widget _footer() {
    final plan = _selectedPlan;
    final disabled = plan == null || _isCurrent(plan);

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: ZiColors.surface,
        border: Border(top: BorderSide(color: ZiColors.border)),
      ),
      child: Row(
        children: [
          Expanded(
            child: ZiButtonB(
              label: 'Back',
              variant: ZiButtonVariantB.outline,
              action: () => Navigator.pop(context),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            flex: 2,
            child: ZiButtonB(
              label: plan == null
                  ? 'Select a Plan'
                  : _isCurrent(plan)
                  ? 'Current Plan'
                  : (plan.buttonLabel ?? 'Upgrade to ${plan.name}'),
              disabled: disabled,
              action: disabled ? null : () => _upgrade(plan),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _upgrade(ShellPlan plan) async {
    final phone = _supportPhone();
    if (phone.isEmpty) {
      ZiFeedback.snackbar(
        context,
        message: 'Support phone number is not configured.',
      );
      return;
    }

    final text = Uri.encodeComponent(
      'Hi, I want to upgrade my *${ShellData.appInfo.title}* account '
      'from ${widget.currentPlan} to ${plan.name} plan.',
    );
    final uri = Uri.parse('https://wa.me/$phone?text=$text');

    try {
      final opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
      if (!mounted) return;
      if (opened) {
        Navigator.pop(context);
      } else {
        ZiFeedback.snackbar(context, message: 'Unable to open WhatsApp.');
      }
    } catch (_) {
      if (mounted) {
        ZiFeedback.snackbar(context, message: 'Failed to open WhatsApp.');
      }
    }
  }

  String _supportPhone() {
    for (final item in ShellData.appContact.items ?? const <String>[]) {
      if (item.toLowerCase().startsWith('phone:')) {
        return item
            .substring(item.indexOf(':') + 1)
            .replaceAll(RegExp(r'[^0-9]'), '');
      }
    }
    return '';
  }
}

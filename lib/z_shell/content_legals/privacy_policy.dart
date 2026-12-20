import 'package:flutter/material.dart';
import 'package:zi_core/zi_core_io.dart';

import '../app_shell_io.dart';

class PrivacyPolicyPage extends StatelessWidget {
  const PrivacyPolicyPage({super.key});

  @override
  Widget build(BuildContext context) {
    final content = ShellData.appPrivacyPolicy;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: ZiAppBarB(title: 'Policy'),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ─── Header ─────────────────────────────────
              heroSectionContent(
                icon: Icons.privacy_tip_outlined,
                title: content.title,
                content: content.info,
              ),

              const SizedBox(height: 24),

              // ─── Introduction ───────────────────────────
              if (content.description != null) ...[
                _sectionCard(
                  context,
                  title: 'Overview',
                  child: Text(
                    content.description!,
                    style: theme.textTheme.bodyMedium?.copyWith(height: 1.7),
                    textAlign: TextAlign.justify,
                  ),
                ),

                const SizedBox(height: 16),
              ],

              // ─── Privacy Sections ────────────────────────
              if (content.items != null)
                ...content.items!.map((item) {
                  final parts = item.split('\n');

                  final heading = parts.first;
                  final description = parts.skip(1).join('\n');

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: _sectionCard(
                      context,
                      title: heading,
                      child: Text(
                        description,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          height: 1.7,
                        ),
                        textAlign: TextAlign.justify,
                      ),
                    ),
                  );
                }),

              // ─── Website Button ─────────────────────────
              if (content.url != null && content.url!.trim().isNotEmpty) ...[
                const SizedBox(height: 8),

                Center(
                  child: ZiButtonB(
                    label: "Visit Privacy Policy",
                    variant: ZiButtonVariantB.chip,
                    action: () => ZiTapAction(
                      type: ZiTapActionType.openUrl,
                      url: content.url,
                    ).execute(context),
                  ),
                ),
              ],

              const SizedBox(height: 10),

              // ─── Footer ─────────────────────────────────
              Center(
                child: Text(
                  'Your privacy matters to us.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  // ─── Section Card ────────────────────────────────────────
  Widget _sectionCard(
    BuildContext context, {
    required String title,
    required Widget child,
  }) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: colorScheme.outlineVariant.withValues(alpha: 0.5),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: colorScheme.primary,
            ),
          ),
          const SizedBox(height: 10),
          child,
        ],
      ),
    );
  }
}

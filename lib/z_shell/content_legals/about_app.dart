import 'package:flutter/material.dart';
import 'package:zi_core/zi_core_io.dart';
import 'package:zi_core_store/zi_core_store.dart';

import '../z_shell_io.dart';

class AboutPageView extends StatelessWidget {
  const AboutPageView({super.key});

  @override
  Widget build(BuildContext context) {
    final content = ShellData.appAbout;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: ZiAppBarB(title: 'About Us'),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ─── App Header ──────────────────────────────
              Center(
                child: Column(
                  children: [
                    if (content.image != null)
                      Image.asset(
                        content.image!,
                        width: 90,
                        height: 90,
                        fit: BoxFit.contain,
                      ),

                    const SizedBox(height: 16),

                    Text(
                      content.title,
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    Center(
                      child: Text(
                        ZiStore.app.info.versionString,
                        style: ZiTypoStyles.noXsm,
                      ),
                    ),
                    const SizedBox(height: 8),

                    Text(
                      content.info,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              // ─── Description ─────────────────────────────
              if (content.description != null) ...[
                _sectionCard(
                  context,
                  title: 'About App',
                  child: Text(
                    content.description!,
                    style: theme.textTheme.bodySmall?.copyWith(height: 1.7),
                    textAlign: TextAlign.justify,
                  ),
                ),
                const SizedBox(height: 16),
              ],

              // ─── Content Sections ────────────────────────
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
              // ─── Website Button ─────────────────────────────────
              if (content.url != null && content.url!.trim().isNotEmpty) ...[
                const SizedBox(height: 12),
                Center(
                  child: ZiButtonB(
                    label: "Visit Our Website",
                    variant: ZiButtonVariantB.chip,
                    action: () => ZiTapAction(
                      type: ZiTapActionType.openUrl,
                      url: content.url,
                    ).execute(context),
                  ),
                ),
              ],
              const SizedBox(height: 24),

              // ─── Footer ──────────────────────────────────
              Center(
                child: Text(
                  'Powered by ZiCore',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ),

              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  // ─── Reusable Section Card ────────────────────────────────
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
            style: theme.textTheme.titleSmall?.copyWith(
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

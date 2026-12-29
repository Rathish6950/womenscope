import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/ws_card.dart';
import '../../../../core/widgets/ws_icon_badge.dart';
import '../../../../core/widgets/ws_responsive_container.dart';

class PracticalGuidanceScreen extends StatelessWidget {
  const PracticalGuidanceScreen({super.key});

  static const List<_GuidanceSection> _sections = [
    _GuidanceSection(
      icon: Icons.edit_note_rounded,
      title: '1. Documenting Concerns Safely',
      steps: [
        'Write down dates, times, locations, and what happened while details are fresh.',
        'Save screenshots, emails, messages, call logs, or photos in a safe place (such as a secure cloud folder or trusted contact).',
        'Note the names of anyone who witnessed the event or whom you told afterwards.',
        'Only collect evidence where it is safe for you to do so.',
      ],
    ),
    _GuidanceSection(
      icon: Icons.report_outlined,
      title: '2. Reporting an Incident',
      steps: [
        'In immediate danger, call 112 (Emergency) or 181 (Women Helpline) — available 24/7.',
        'For cyber harassment or online fraud, report promptly via helpline 1930 or cybercrime.gov.in.',
        'At a police station, you can request a Zero FIR regardless of where the incident took place (BNSS, s. 173).',
        'For workplace harassment, submit a written complaint to your Internal Committee (IC) or District Local Committee (LC).',
      ],
    ),
    _GuidanceSection(
      icon: Icons.support_agent_rounded,
      title: '3. Finding Legal Assistance',
      steps: [
        'Women are eligible for free legal aid through District, State, or National Legal Services Authorities (DLSA / SLSA / NALSA).',
        'Protection Officers and One Stop Centres (Sakhi Centres) can help connect you with shelter, medical care, and legal support.',
        'When speaking with a lawyer, bring a brief timeline and copies (not originals) of your supporting records.',
      ],
    ),
    _GuidanceSection(
      icon: Icons.info_outline_rounded,
      title: '4. General Options & Limitations',
      steps: [
        'Legal processes can involve civil remedies (such as protection or maintenance orders) and/or criminal complaints.',
        'Timelines, procedures, and outcomes depend on the specific facts of each case and applicable laws.',
        'WomenScope provides educational information only — it does not give legal advice, guarantee outcomes, or replace a qualified advocate.',
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Practical Legal Guidance'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: WsResponsiveContainer(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                WsCard(
                  gradient: AppColors.softLavenderGradient,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const WsIconBadge(icon: Icons.shield_outlined),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: Text(
                          'Educational guide only. WomenScope is not a law firm and cannot guarantee legal outcomes. Please consult a qualified lawyer for advice on your specific situation.',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.onSurface,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                ..._sections.map(
                  (section) => Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.md),
                    child: WsCard(
                      padding: EdgeInsets.zero,
                      child: ExpansionTile(
                        initiallyExpanded: true,
                        leading: WsIconBadge(
                          icon: section.icon,
                          size: 40,
                          iconSize: 20,
                        ),
                        title: Text(
                          section.title,
                          style: theme.textTheme.titleMedium,
                        ),
                        childrenPadding: const EdgeInsets.fromLTRB(
                          AppSpacing.md,
                          0,
                          AppSpacing.md,
                          AppSpacing.md,
                        ),
                        children: section.steps
                            .map(
                              (step) => Padding(
                                padding: const EdgeInsets.only(
                                  bottom: AppSpacing.xs,
                                ),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Icon(
                                      Icons.check_circle_outline_rounded,
                                      size: AppSpacing.iconSm,
                                      color: theme.colorScheme.primary,
                                    ),
                                    const SizedBox(width: AppSpacing.xs),
                                    Expanded(
                                      child: Text(
                                        step,
                                        style: theme.textTheme.bodyMedium
                                            ?.copyWith(
                                          color: theme.colorScheme.onSurface,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            )
                            .toList(),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _GuidanceSection {
  const _GuidanceSection({
    required this.icon,
    required this.title,
    required this.steps,
  });

  final IconData icon;
  final String title;
  final List<String> steps;
}

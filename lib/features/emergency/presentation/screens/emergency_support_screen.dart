import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/ws_card.dart';
import '../../../../core/widgets/ws_icon_badge.dart';
import '../../../../core/widgets/ws_responsive_container.dart';

class EmergencyContact {
  const EmergencyContact({
    required this.name,
    required this.number,
    required this.availability,
    required this.description,
    required this.isUrgent,
    this.website,
  });

  final String name;
  final String number;
  final String availability;
  final String description;
  final bool isUrgent;
  final String? website;
}

class EmergencySupportScreen extends StatelessWidget {
  const EmergencySupportScreen({super.key});

  static const List<EmergencyContact> _emergencyContacts = [
    EmergencyContact(
      name: 'National Emergency Response',
      number: '112',
      availability: '24/7 • Pan-India',
      description: 'Immediate police, ambulance, fire, and urgent rescue.',
      isUrgent: true,
      website: 'https://112.gov.in/',
    ),
    EmergencyContact(
      name: 'Women Helpline',
      number: '181',
      availability: '24/7 • State-operated',
      description:
          'Crisis response, referral to One Stop Centres, police, shelter, and legal aid.',
      isUrgent: true,
      website: 'https://wcd.nic.in/',
    ),
    EmergencyContact(
      name: 'National Cyber Crime Helpline',
      number: '1930',
      availability: '24/7 • Financial & cyber fraud',
      description: 'Urgent reporting for cyber harassment, impersonation, and online fraud.',
      isUrgent: true,
      website: 'https://cybercrime.gov.in/',
    ),
  ];

  static const List<EmergencyContact> _supportContacts = [
    EmergencyContact(
      name: 'Childline (Under 18)',
      number: '1098',
      availability: '24/7 • Pan-India',
      description: 'Emergency support and protection for children and adolescents.',
      isUrgent: false,
    ),
    EmergencyContact(
      name: 'National Commission for Women (NCW)',
      number: '7827170170',
      availability: 'Helpline • Check official hours',
      description: 'Complaint guidance and support related to women’s rights.',
      isUrgent: false,
      website: 'https://ncw.nic.in/',
    ),
    EmergencyContact(
      name: 'Free Legal Aid (NALSA)',
      number: '15100',
      availability: 'Office hours • State variations apply',
      description: 'Connects eligible women to free legal services via DLSA/SLSA.',
      isUrgent: false,
      website: 'https://nalsa.gov.in/',
    ),
  ];

  void _copyContact(BuildContext context, String value, String label) {
    Clipboard.setData(ClipboardData(text: value));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$label copied: $value')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Emergency & Support Centre')),
      body: SafeArea(
        child: SingleChildScrollView(
          child: WsResponsiveContainer(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                WsCard(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      WsIconBadge(
                        icon: Icons.warning_amber_rounded,
                        iconColor: AppColors.error,
                        backgroundColor: AppColors.error.withValues(alpha: 0.1),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: Text(
                          'If you are in immediate physical danger, call 112 right away. WomenScope is an information app — it cannot dispatch emergency responders.',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.onSurface,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                Text(
                  'Immediate Emergency Help',
                  style: theme.textTheme.titleLarge,
                ),
                const SizedBox(height: AppSpacing.xs),
                ..._emergencyContacts.map(
                  (c) => Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                    child: _ContactCard(
                      contact: c,
                      onCall: () => _copyContact(context, c.number, 'Number'),
                      onCopyLink: c.website == null
                          ? null
                          : () => _copyContact(context, c.website!, 'Website'),
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  'General Support & Legal Aid',
                  style: theme.textTheme.titleLarge,
                ),
                const SizedBox(height: AppSpacing.xs),
                ..._supportContacts.map(
                  (c) => Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                    child: _ContactCard(
                      contact: c,
                      onCall: () => _copyContact(context, c.number, 'Number'),
                      onCopyLink: c.website == null
                          ? null
                          : () => _copyContact(context, c.website!, 'Website'),
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  'Availability Note: Helpline response times and hours may vary by state, telecom network, or local office schedules. Always verify current numbers on official government portals.',
                  style: theme.textTheme.labelSmall,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ContactCard extends StatelessWidget {
  const _ContactCard({
    required this.contact,
    required this.onCall,
    this.onCopyLink,
  });

  final EmergencyContact contact;
  final VoidCallback onCall;
  final VoidCallback? onCopyLink;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final accent = contact.isUrgent ? AppColors.error : theme.colorScheme.primary;

    return WsCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              WsIconBadge(
                icon: contact.isUrgent
                    ? Icons.phone_in_talk_rounded
                    : Icons.support_agent_rounded,
                iconColor: accent,
                backgroundColor: accent.withValues(alpha: 0.1),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(contact.name, style: theme.textTheme.titleMedium),
                    Text(
                      contact.availability,
                      style: theme.textTheme.labelSmall?.copyWith(color: accent),
                    ),
                  ],
                ),
              ),
              Text(
                contact.number,
                style: theme.textTheme.titleLarge?.copyWith(color: accent),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(contact.description, style: theme.textTheme.bodyMedium),
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: AppSpacing.xs,
            children: [
              FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: accent,
                  foregroundColor: AppColors.white,
                ),
                onPressed: onCall,
                icon: const Icon(Icons.call_rounded, size: 18),
                label: Text('Call ${contact.number}'),
              ),
              if (onCopyLink != null)
                OutlinedButton.icon(
                  onPressed: onCopyLink,
                  icon: const Icon(Icons.public_rounded, size: 18),
                  label: const Text('Official Site'),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

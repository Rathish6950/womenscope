import 'package:flutter/material.dart';

class RealLifeScenario {
  const RealLifeScenario({
    required this.id,
    required this.category,
    required this.title,
    required this.situation,
    required this.icon,
    required this.relevantRights,
    required this.safeNextSteps,
    required this.supportChannels,
  });

  final String id;
  final String category;
  final String title;
  final String situation;
  final IconData icon;
  final List<String> relevantRights;
  final List<String> safeNextSteps;
  final List<String> supportChannels;
}

class ScenariosData {
  const ScenariosData._();

  static const List<RealLifeScenario> scenarios = [
    RealLifeScenario(
      id: 'workplace_harassment',
      category: 'Harassment',
      title: 'Unwanted Messages from a Colleague',
      situation:
          'A senior colleague keeps sending personal messages late at night and makes uncomfortable remarks during meetings.',
      icon: Icons.work_outline_rounded,
      relevantRights: [
        'Right to a safe, harassment-free workplace under the POSH Act, 2013.',
        'Right to strict confidentiality during any complaint or inquiry.',
        'Protection against retaliation at work.',
      ],
      safeNextSteps: [
        'Save screenshots of messages with dates and note meeting incidents.',
        'If comfortable, clearly state that the messages are unwelcome.',
        'Consider submitting a written complaint to your Internal Committee (IC) or Local Committee (LC).',
      ],
      supportChannels: [
        'Internal Committee (IC) at your workplace',
        'District Local Committee (LC)',
        'Women Helpline 181',
      ],
    ),
    RealLifeScenario(
      id: 'domestic_violence',
      category: 'Domestic Violence',
      title: 'Controlled Finances & Threats at Home',
      situation:
          'A partner restricts access to household money, threatens to force you out of the home, and isolates you from family.',
      icon: Icons.shield_outlined,
      relevantRights: [
        'Protection against emotional, verbal, and economic abuse under PWDVA, 2005.',
        'Right to reside safely in the shared household.',
        'Right to seek protection, residence, and monetary relief orders.',
      ],
      safeNextSteps: [
        'Keep important documents and emergency cash/contacts in a safe place if possible.',
        'Reach out to a trusted friend, family member, or support centre privately.',
        'You can ask a Protection Officer about safe options without rushing your decision.',
      ],
      supportChannels: [
        'Women Helpline 181 (24/7)',
        'National Emergency 112',
        'Sakhi One Stop Centre & District Protection Officer',
      ],
    ),
    RealLifeScenario(
      id: 'workplace_discrimination',
      category: 'Workplace Discrimination',
      title: 'Lower Pay for the Same Role',
      situation:
          'You discover that a colleague with the same role, hours, and experience is being paid significantly more.',
      icon: Icons.balance_rounded,
      relevantRights: [
        'Constitutional principle of equal pay for equal work (Article 39(d)).',
        'Protection against gender-based discrimination in employment (Articles 14 & 15).',
      ],
      safeNextSteps: [
        'Keep copies of your offer letter, payslips, and job description.',
        'Document your responsibilities and achievements clearly.',
        'Request a calm written review with HR, or seek guidance from a legal aid clinic if unresolved.',
      ],
      supportChannels: [
        'HR / Grievance Redressal Officer',
        'District Legal Services Authority (DLSA)',
        'Labour Commissioner Office',
      ],
    ),
    RealLifeScenario(
      id: 'cyber_abuse',
      category: 'Cyber Abuse',
      title: 'Fake Social Media Profile',
      situation:
          'Someone creates a fake account using your photos and name to message people you know and damage your reputation.',
      icon: Icons.devices_rounded,
      relevantRights: [
        'Protection against online stalking and impersonation under BNS, 2023 (s. 78) and cyber laws.',
        'Right to file a Zero FIR or e-FIR under BNSS, 2023 (s. 173).',
      ],
      safeNextSteps: [
        'Take clear screenshots of the profile, URL, posts, and messages before blocking.',
        'Report the impersonating account directly on the platform.',
        'File a complaint on cybercrime.gov.in or call 1930.',
      ],
      supportChannels: [
        'Cyber Crime Helpline 1930',
        'National Cyber Crime Portal (cybercrime.gov.in)',
        'Nearest Police Station (Zero FIR)',
      ],
    ),
    RealLifeScenario(
      id: 'family_matters',
      category: 'Family Matters',
      title: 'Need for Maintenance After Separation',
      situation:
          'After living separately, you are struggling to cover rent and daily expenses for yourself and your child.',
      icon: Icons.family_restroom_rounded,
      relevantRights: [
        'Right to claim maintenance for yourself and dependent children under BNSS, 2023 (s. 144).',
        'Eligibility for free legal representation through Legal Services Authorities.',
      ],
      safeNextSteps: [
        'Collect basic records of monthly expenses, school fees, and household income if available.',
        'Speak with a free legal aid lawyer to understand your options and expected timelines.',
        'Remember: asking for information does not force you to start a case right away.',
      ],
      supportChannels: [
        'District Legal Services Authority (DLSA)',
        'Family Court Counselling Centre',
        'Women Helpline 181',
      ],
    ),
  ];
}

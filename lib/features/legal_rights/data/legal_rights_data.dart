import 'package:flutter/material.dart';

class LegalRightCategory {
  const LegalRightCategory({
    required this.id,
    required this.title,
    required this.tamilTitle,
    required this.summary,
    required this.icon,
    required this.keyPoints,
  });

  final String id;
  final String title;
  final String tamilTitle;
  final String summary;
  final IconData icon;
  final List<String> keyPoints;
}

class LegalRightsData {
  const LegalRightsData._();

  static const List<LegalRightCategory> categories = [
    LegalRightCategory(
      id: 'constitutional',
      title: 'Constitutional Rights',
      tamilTitle: 'அரசியலமைப்பு உரிமைகள்',
      summary: 'Equal status, dignity, and protection against discrimination under the law.',
      icon: Icons.account_balance_rounded,
      keyPoints: [
        'Right to equality before the law and equal protection.',
        'No discrimination based on gender in public life or employment.',
        'Right to life, personal liberty, and dignity.',
        'Special provisions empowering women and children.',
      ],
    ),
    LegalRightCategory(
      id: 'family',
      title: 'Family & Maintenance',
      tamilTitle: 'குடும்பம் மற்றும் பராமரிப்பு',
      summary: 'Rights to financial support, child custody, and fair family decisions.',
      icon: Icons.family_restroom_rounded,
      keyPoints: [
        'Right to claim maintenance for yourself and dependent children.',
        'Equal consideration in guardianship and child custody matters.',
        'Protection of residence in the shared household.',
      ],
    ),
    LegalRightCategory(
      id: 'marriage',
      title: 'Marriage Rights',
      tamilTitle: 'திருமண உரிமைகள்',
      summary: 'Consent, legal age, registration, and protection from dowry demands.',
      icon: Icons.favorite_outline_rounded,
      keyPoints: [
        'Right to marry with free consent at the legal age.',
        'Dowry demands and harassment are strictly illegal.',
        'Marriage registration provides strong legal proof of rights.',
      ],
    ),
    LegalRightCategory(
      id: 'divorce',
      title: 'Divorce & Separation',
      tamilTitle: 'விவாகரத்து மற்றும் பிரிவு',
      summary: 'Fair legal process for separation, alimony, and children’s welfare.',
      icon: Icons.balance_rounded,
      keyPoints: [
        'Right to seek divorce or judicial separation on legal grounds.',
        'Right to fair alimony, maintenance, and return of streedhan.',
        'Child’s best interest guides custody and visitation.',
      ],
    ),
    LegalRightCategory(
      id: 'property',
      title: 'Property & Inheritance',
      tamilTitle: 'சொத்து மற்றும் வாரிசு உரிமை',
      summary: 'Equal share in ancestral and family property, plus independent ownership.',
      icon: Icons.home_work_outlined,
      keyPoints: [
        'Equal inheritance rights in ancestral property alongside brothers.',
        'Full ownership over self-earned property and streedhan.',
        'Right to sell, gift, or manage your own property independently.',
      ],
    ),
    LegalRightCategory(
      id: 'domestic_violence',
      title: 'Domestic Violence',
      tamilTitle: 'குடும்ப வன்முறை பாதுகாப்பு',
      summary: 'Fast protection orders against physical, emotional, verbal, or financial abuse.',
      icon: Icons.shield_outlined,
      keyPoints: [
        'Protection covers physical, emotional, sexual, and economic abuse.',
        'Right to reside in the shared household safely.',
        'Free shelter, medical help, and legal assistance via Protection Officers.',
      ],
    ),
    LegalRightCategory(
      id: 'workplace',
      title: 'Workplace Safety',
      tamilTitle: 'பணியிட பாதுகாப்பு',
      summary: 'Equal pay, safe environment, and protection from workplace harassment.',
      icon: Icons.work_outline_rounded,
      keyPoints: [
        'Right to a harassment-free workplace and Internal Complaints Committee (ICC).',
        'Equal pay for equal work regardless of gender.',
        'Confidential complaint handling and protection from retaliation.',
      ],
    ),
    LegalRightCategory(
      id: 'education',
      title: 'Education Rights',
      tamilTitle: 'கல்வி உரிமைகள்',
      summary: 'Equal access to schooling, scholarships, and safe learning campuses.',
      icon: Icons.school_outlined,
      keyPoints: [
        'Right to free and compulsory elementary education.',
        'Protection against gender-based bias or harassment in institutions.',
        'Access to government scholarships and skill-development programs.',
      ],
    ),
    LegalRightCategory(
      id: 'health',
      title: 'Health & Maternity',
      tamilTitle: 'சுகாதாரம் மற்றும் மகப்பேறு',
      summary: 'Paid maternity leave, safe maternal care, and reproductive dignity.',
      icon: Icons.local_hospital_outlined,
      keyPoints: [
        'Right to paid maternity leave and job security for eligible workers.',
        'Access to essential maternal healthcare and safe medical services.',
        'Protection of medical privacy and informed consent.',
      ],
    ),
    LegalRightCategory(
      id: 'cyber',
      title: 'Cyber Safety',
      tamilTitle: 'இணையப் பாதுகாப்பு',
      summary: 'Protection from online stalking, non-consensual sharing, and digital fraud.',
      icon: Icons.devices_rounded,
      keyPoints: [
        'Online harassment, impersonation, and stalking are punishable offences.',
        'Report cyber crimes quickly using helpline 1930 or the national portal.',
        'Preserve screenshots and links as digital evidence.',
      ],
    ),
    LegalRightCategory(
      id: 'legal_aid',
      title: 'Legal Aid & Police Rights',
      tamilTitle: 'இலவச சட்ட உதவி & காவல்துறை உரிமைகள்',
      summary: 'Free legal representation and dignified treatment during police procedures.',
      icon: Icons.gavel_rounded,
      keyPoints: [
        'Women are eligible for free legal aid through Legal Services Authorities.',
        'Right to file a Zero FIR at any police station.',
        'Right to have a female officer present during questioning or arrest.',
      ],
    ),
  ];
}

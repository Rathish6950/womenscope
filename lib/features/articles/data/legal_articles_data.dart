class ArticleFaq {
  const ArticleFaq({
    required this.question,
    required this.answer,
  });

  final String question;
  final String answer;
}

class LegalArticle {
  const LegalArticle({
    required this.id,
    required this.title,
    required this.category,
    required this.readTime,
    required this.appliesTo,
    required this.dailyLifeMeaning,
    required this.examples,
    required this.keyPoints,
    required this.relatedProvisions,
    required this.faqs,
    required this.sourceLabel,
    required this.sourceUrl,
  });

  final String id;
  final String title;
  final String category;
  final String readTime;
  final String appliesTo;
  final String dailyLifeMeaning;
  final List<String> examples;
  final List<String> keyPoints;
  final List<String> relatedProvisions;
  final List<ArticleFaq> faqs;
  final String sourceLabel;
  final String sourceUrl;
}

class LegalArticlesData {
  const LegalArticlesData._();

  static const List<LegalArticle> articles = [
    LegalArticle(
      id: 'posh_guide',
      title: 'Your Right to a Safe Workplace',
      category: 'Workplace Safety',
      readTime: '5 min read',
      appliesTo:
          'All women working in offices, shops, hospitals, schools, factories, or domestic work — whether full-time, part-time, contract, intern, or visitor.',
      dailyLifeMeaning:
          'Every workplace must prevent unwelcome behaviour, handle complaints confidentially, and protect you from retaliation.',
      examples: [
        'Repeated unwanted comments, messages, or jokes about your appearance.',
        'A supervisor hinting at promotion or job security in exchange for personal favours.',
        'Hostile behaviour during work travel, video calls, or office chats.',
      ],
      keyPoints: [
        'Workplaces with 10+ employees must have an Internal Committee (IC).',
        'Smaller workplaces and domestic workers can approach the District Local Committee (LC).',
        'File a written complaint within 3 months of the incident (extendable up to 3 months).',
        'Your identity and inquiry details must remain strictly confidential.',
      ],
      relatedProvisions: [
        'POSH Act, 2013 — Sections 4, 6, 9, 16',
        'Constitution of India — Articles 14, 15, 21',
        'Bharatiya Nyaya Sanhita, 2023 — Section 75 (Sexual Harassment)',
      ],
      faqs: [
        ArticleFaq(
          question: 'Can I complain if I am an intern or on probation?',
          answer:
              'Yes. The POSH Act protects every woman at a workplace regardless of employment status or age.',
        ),
        ArticleFaq(
          question: 'What if my company has fewer than 10 staff?',
          answer:
              'You can file your complaint with the Local Committee (LC) appointed by the District Officer.',
        ),
      ],
      sourceLabel: 'India Code — POSH Act, 2013',
      sourceUrl: 'https://www.indiacode.nic.in/handle/123456789/2104',
    ),
    LegalArticle(
      id: 'pwdva_guide',
      title: 'Protection from Domestic Violence',
      category: 'Safety & Family',
      readTime: '6 min read',
      appliesTo:
          'Any woman facing abuse in a shared household — including a wife, partner, daughter, mother, or sister.',
      dailyLifeMeaning:
          'Domestic violence is not limited to physical hitting. Verbal insults, threats, isolation, and stopping your access to money or basic needs are also covered.',
      examples: [
        'Being threatened, humiliated, or prevented from meeting family or working.',
        'Having household money, salary, or essential documents withheld.',
        'Being forced out of the home you live in.',
      ],
      keyPoints: [
        'You have the right to reside in the shared household safely.',
        'Courts can issue fast protection, residence, and monetary relief orders.',
        'Free shelter, medical help, and legal aid are available through Protection Officers.',
      ],
      relatedProvisions: [
        'PWDVA, 2005 — Sections 3, 17, 18, 19, 20, 22',
        'BNSS, 2023 — Section 144 (Maintenance)',
        'BNS, 2023 — Section 85 (Cruelty)',
      ],
      faqs: [
        ArticleFaq(
          question: 'Do I have to leave my home to seek help?',
          answer:
              'No. The law specifically protects your right to stay safely in the shared household.',
        ),
        ArticleFaq(
          question: 'Who should I call in an immediate emergency?',
          answer: 'Call Women Helpline 181 or National Emergency 112 (24/7).',
        ),
      ],
      sourceLabel: 'India Code — PWDVA, 2005',
      sourceUrl: 'https://www.indiacode.nic.in/handle/123456789/2021',
    ),
    LegalArticle(
      id: 'cyber_guide',
      title: 'Staying Safe Online: Your Cyber Rights',
      category: 'Cyber Safety',
      readTime: '4 min read',
      appliesTo:
          'Every woman using phones, social media, messaging apps, email, or online banking.',
      dailyLifeMeaning:
          'Online harassment, fake profiles, stalking, and sharing private photos without consent are crimes — just like offline abuse.',
      examples: [
        'Someone repeatedly messaging or monitoring your online activity after you said no.',
        'A fake account impersonating you to harm your reputation.',
        'Threats to share private images or demanding money online.',
      ],
      keyPoints: [
        'Save screenshots, URLs, phone numbers, and chat timestamps immediately.',
        'Report quickly via Cyber Crime Helpline 1930 or cybercrime.gov.in.',
        'You can file a Zero FIR at any police station regardless of location.',
      ],
      relatedProvisions: [
        'BNS, 2023 — Section 78 (Stalking)',
        'BNSS, 2023 — Section 173 (Zero FIR & e-FIR)',
        'Information Technology Act, 2000 (Applicable cyber provisions)',
      ],
      faqs: [
        ArticleFaq(
          question: 'Should I block the harasser right away?',
          answer:
              'Capture clear screenshots and profile links first so you keep evidence, then block and report.',
        ),
      ],
      sourceLabel: 'National Cyber Crime Reporting Portal',
      sourceUrl: 'https://cybercrime.gov.in/',
    ),
  ];
}

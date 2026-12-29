class LegalResource {
  const LegalResource({
    required this.id,
    required this.title,
    required this.category,
    required this.description,
    required this.url,
    required this.lastVerified,
  });

  final String id;
  final String title;
  final String category;
  final String description;
  final String url;
  final String lastVerified;
}

class LegalResourcesData {
  const LegalResourcesData._();

  static const List<LegalResource> resources = [
    LegalResource(
      id: 'india_code',
      title: 'India Code',
      category: 'Official Acts',
      description:
          'Digital repository of all Central and State Acts, including PWDVA 2005, POSH Act 2013, BNS 2023, and BNSS 2023.',
      url: 'https://www.indiacode.nic.in/',
      lastVerified: 'Verified Dec 2026',
    ),
    LegalResource(
      id: 'constitution',
      title: 'Constitution of India (Legislative Dept.)',
      category: 'Official Acts',
      description:
          'Official text and amendments of the Constitution of India published by the Ministry of Law and Justice.',
      url: 'https://legislative.gov.in/constitution-of-india/',
      lastVerified: 'Verified Dec 2026',
    ),
    LegalResource(
      id: 'nalsa',
      title: 'NALSA — Free Legal Aid',
      category: 'Legal Aid',
      description:
          'National Legal Services Authority providing free legal representation and Lok Adalat services to eligible women.',
      url: 'https://nalsa.gov.in/',
      lastVerified: 'Verified Dec 2026',
    ),
    LegalResource(
      id: 'ncw',
      title: 'National Commission for Women (NCW)',
      category: 'Women’s Rights',
      description:
          'Statutory body safeguarding women’s constitutional and legal rights, with online complaint registration.',
      url: 'https://ncw.nic.in/',
      lastVerified: 'Verified Dec 2026',
    ),
    LegalResource(
      id: 'cybercrime',
      title: 'National Cyber Crime Reporting Portal',
      category: 'Safety & Reporting',
      description:
          'Official Government of India portal to report cyber crimes, online harassment, and financial fraud.',
      url: 'https://cybercrime.gov.in/',
      lastVerified: 'Verified Dec 2026',
    ),
    LegalResource(
      id: 'mwcd',
      title: 'Ministry of Women & Child Development',
      category: 'Government Schemes',
      description:
          'Official information on One Stop Centres (Sakhi), Women Helpline 181, and welfare schemes.',
      url: 'https://wcd.nic.in/',
      lastVerified: 'Verified Dec 2026',
    ),
  ];
}

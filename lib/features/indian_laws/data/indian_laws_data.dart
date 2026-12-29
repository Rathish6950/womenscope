class LawProvision {
  const LawProvision({
    required this.section,
    required this.title,
    required this.summary,
  });

  final String section;
  final String title;
  final String summary;
}

class IndianLaw {
  const IndianLaw({
    required this.id,
    required this.name,
    required this.shortName,
    required this.yearAndStatus,
    required this.overview,
    required this.sourceLabel,
    required this.sourceUrl,
    required this.provisions,
  });

  final String id;
  final String name;
  final String shortName;
  final String yearAndStatus;
  final String overview;
  final String sourceLabel;
  final String sourceUrl;
  final List<LawProvision> provisions;
}

class IndianLawsData {
  const IndianLawsData._();

  static const List<IndianLaw> laws = [
    IndianLaw(
      id: 'constitution',
      name: 'Constitution of India',
      shortName: 'Constitution',
      yearAndStatus: '1950 • Supreme Law of India',
      overview:
          'Guarantees equality, non-discrimination, dignity, and empowers the State to make special provisions for women.',
      sourceLabel: 'India Code / Legislative Dept.',
      sourceUrl: 'https://legislative.gov.in/constitution-of-india/',
      provisions: [
        LawProvision(
          section: 'Article 14',
          title: 'Equality before Law',
          summary: 'Guarantees equal protection of the laws to all persons.',
        ),
        LawProvision(
          section: 'Article 15(1) & 15(3)',
          title: 'Prohibition of Discrimination',
          summary:
              'Bars discrimination on grounds of sex and allows special laws for women and children.',
        ),
        LawProvision(
          section: 'Article 21',
          title: 'Life & Personal Liberty',
          summary:
              'Includes the right to live with dignity, safety, privacy, and bodily autonomy.',
        ),
        LawProvision(
          section: 'Article 39(a) & 39(d)',
          title: 'Livelihood & Equal Pay',
          summary:
              'Directs equal right to livelihood and equal pay for equal work for men and women.',
        ),
        LawProvision(
          section: 'Article 42',
          title: 'Maternity Relief',
          summary: 'Just and humane conditions of work and maternity relief.',
        ),
        LawProvision(
          section: 'Article 51A(e)',
          title: 'Fundamental Duty',
          summary:
              'Renounce practices derogatory to the dignity of women.',
        ),
      ],
    ),
    IndianLaw(
      id: 'pwdva',
      name: 'Protection of Women from Domestic Violence Act, 2005',
      shortName: 'PWDVA, 2005',
      yearAndStatus: 'Act No. 43 of 2005 • In Force',
      overview:
          'Civil law offering swift protection, residence, and financial relief against domestic abuse.',
      sourceLabel: 'India Code',
      sourceUrl: 'https://www.indiacode.nic.in/handle/123456789/2021',
      provisions: [
        LawProvision(
          section: 'Section 3',
          title: 'Definition of Domestic Violence',
          summary:
              'Covers physical, sexual, verbal, emotional, and economic abuse.',
        ),
        LawProvision(
          section: 'Section 17',
          title: 'Right to Shared Household',
          summary: 'Protects a woman’s right to reside in the shared home.',
        ),
        LawProvision(
          section: 'Section 18',
          title: 'Protection Orders',
          summary: 'Stops the abuser from committing or aiding further abuse.',
        ),
        LawProvision(
          section: 'Section 19',
          title: 'Residence Orders',
          summary: 'Ensures safe accommodation or bars dispossession.',
        ),
        LawProvision(
          section: 'Section 20 & 22',
          title: 'Monetary Relief & Compensation',
          summary:
              'Covers expenses, loss of earnings, and compensation for injuries.',
        ),
      ],
    ),
    IndianLaw(
      id: 'posh',
      name:
          'Sexual Harassment of Women at Workplace (Prevention, Prohibition and Redressal) Act, 2013',
      shortName: 'POSH Act, 2013',
      yearAndStatus: 'Act No. 14 of 2013 • In Force',
      overview:
          'Requires safe workplaces and confidential complaint redressal across public and private sectors.',
      sourceLabel: 'India Code',
      sourceUrl: 'https://www.indiacode.nic.in/handle/123456789/2104',
      provisions: [
        LawProvision(
          section: 'Section 4',
          title: 'Internal Committee (IC)',
          summary:
              'Mandatory for every workplace with 10 or more employees.',
        ),
        LawProvision(
          section: 'Section 6',
          title: 'Local Committee (LC)',
          summary:
              'Handles complaints from smaller workplaces or against employers.',
        ),
        LawProvision(
          section: 'Section 9',
          title: 'Filing a Complaint',
          summary:
              'Written complaint within 3 months of the incident (extendable by 3 months).',
        ),
        LawProvision(
          section: 'Section 16',
          title: 'Confidentiality',
          summary:
              'Prohibits publishing the identity of the complainant or proceedings.',
        ),
      ],
    ),
    IndianLaw(
      id: 'bns',
      name: 'Bharatiya Nyaya Sanhita, 2023 (BNS)',
      shortName: 'BNS, 2023',
      yearAndStatus: 'Effective 1 July 2024 • Replaces IPC, 1860',
      overview:
          'Current substantive criminal law defining offences and penalties for crimes against women.',
      sourceLabel: 'India Code / MHA',
      sourceUrl: 'https://www.indiacode.nic.in/handle/123456789/20062',
      provisions: [
        LawProvision(
          section: 'Sections 63–64',
          title: 'Rape',
          summary: 'Defines the offence and prescribes punishment.',
        ),
        LawProvision(
          section: 'Section 74',
          title: 'Assault to Outrage Modesty',
          summary: 'Penalizes criminal force or assault with intent to outrage modesty.',
        ),
        LawProvision(
          section: 'Section 75',
          title: 'Sexual Harassment',
          summary:
              'Covers unwelcome physical contact, demands, remarks, or pornography.',
        ),
        LawProvision(
          section: 'Section 78',
          title: 'Stalking',
          summary: 'Covers physical and electronic monitoring or following.',
        ),
        LawProvision(
          section: 'Section 80 & 85',
          title: 'Dowry Death & Cruelty',
          summary:
              'Addresses dowry-related death (s. 80) and cruelty by husband or relatives (s. 85).',
        ),
      ],
    ),
    IndianLaw(
      id: 'bnss',
      name: 'Bharatiya Nagarik Suraksha Sanhita, 2023 (BNSS)',
      shortName: 'BNSS, 2023',
      yearAndStatus: 'Effective 1 July 2024 • Replaces CrPC, 1973',
      overview:
          'Current criminal procedure law governing FIRs, investigation, arrest safeguards, and maintenance.',
      sourceLabel: 'India Code / MHA',
      sourceUrl: 'https://www.indiacode.nic.in/handle/123456789/20099',
      provisions: [
        LawProvision(
          section: 'Section 43(3)',
          title: 'Safeguards on Arrest',
          summary:
              'A woman may not be arrested after sunset and before sunrise except in exceptional circumstances with prior Magistrate permission.',
        ),
        LawProvision(
          section: 'Section 144',
          title: 'Order for Maintenance',
          summary:
              'Allows wives, children, and parents to claim monthly maintenance.',
        ),
        LawProvision(
          section: 'Section 173',
          title: 'Zero FIR & e-FIR',
          summary:
              'FIR can be registered at any police station regardless of jurisdiction, and electronically with signature within 3 days.',
        ),
        LawProvision(
          section: 'Section 183',
          title: 'Recording of Statements',
          summary:
              'Statements in specified offences against women are recorded by a woman Magistrate wherever practicable.',
        ),
      ],
    ),
    IndianLaw(
      id: 'dowry_succession',
      name: 'Dowry Prohibition Act, 1961 & Hindu Succession (Amendment) Act, 2005',
      shortName: 'Dowry & Succession',
      yearAndStatus: 'Key Special Statutes • In Force',
      overview:
          'Prohibits giving or taking dowry and guarantees equal ancestral property inheritance for daughters.',
      sourceLabel: 'India Code',
      sourceUrl: 'https://www.indiacode.nic.in/',
      provisions: [
        LawProvision(
          section: 'Dowry Act, Sections 3–4',
          title: 'Ban on Dowry & Demands',
          summary: 'Giving, taking, or demanding dowry is a punishable offence.',
        ),
        LawProvision(
          section: 'Hindu Succession Act, Section 6',
          title: 'Equal Coparcenary Rights',
          summary:
              'Daughters have the same rights and liabilities in ancestral property as sons by birth.',
        ),
      ],
    ),
  ];
}

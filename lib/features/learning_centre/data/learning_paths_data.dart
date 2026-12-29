enum LearningLevel { beginner, intermediate, advanced }

class KnowledgeCheck {
  const KnowledgeCheck({
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;
}

class Lesson {
  const Lesson({
    required this.id,
    required this.level,
    required this.title,
    required this.duration,
    required this.summary,
    required this.example,
    required this.check,
  });

  final String id;
  final LearningLevel level;
  final String title;
  final String duration;
  final String summary;
  final String example;
  final KnowledgeCheck check;
}

class LearningPathsData {
  const LearningPathsData._();

  static const List<Lesson> lessons = [
    Lesson(
      id: 'beg_constitution',
      level: LearningLevel.beginner,
      title: 'Equality & Dignity Under the Constitution',
      duration: '4 min',
      summary:
          'Articles 14, 15, and 21 guarantee equal treatment before the law, prohibit sex-based discrimination, and protect life with dignity.',
      example:
          'If a public institution denies you access solely because of your gender, Article 15 protects your right to equality.',
      check: KnowledgeCheck(
        question: 'Which Article protects the right to live with dignity?',
        options: ['Article 14', 'Article 21', 'Article 42'],
        correctIndex: 1,
        explanation:
            'Article 21 guarantees the right to life, personal liberty, and dignity.',
      ),
    ),
    Lesson(
      id: 'beg_helplines',
      level: LearningLevel.beginner,
      title: 'Essential Helplines & First Steps',
      duration: '3 min',
      summary:
          'Memorizing 181 (Women Helpline), 112 (Emergency), and 1930 (Cyber Crime) helps you reach verified support quickly.',
      example:
          'For urgent safety threats, 112 connects you directly to police, ambulance, and emergency rescue.',
      check: KnowledgeCheck(
        question: 'Which number is the 24/7 Women Helpline in India?',
        options: ['181', '1930', '100'],
        correctIndex: 0,
        explanation:
            '181 is the dedicated 24/7 Women Helpline across India.',
      ),
    ),
    Lesson(
      id: 'int_posh',
      level: LearningLevel.intermediate,
      title: 'POSH Act at the Workplace',
      duration: '5 min',
      summary:
          'Every workplace with 10+ employees must form an Internal Committee (IC) to handle harassment complaints confidentially.',
      example:
          'If you work in a smaller office or as a domestic worker, you can approach the District Local Committee (LC).',
      check: KnowledgeCheck(
        question: 'What is the usual time limit to file a POSH complaint?',
        options: ['1 month', '3 months', '1 year'],
        correctIndex: 1,
        explanation:
            'A written complaint is generally filed within 3 months (extendable by another 3 months).',
      ),
    ),
    Lesson(
      id: 'int_zero_fir',
      level: LearningLevel.intermediate,
      title: 'Zero FIR & Police Procedure Safeguards',
      duration: '5 min',
      summary:
          'Under BNSS 2023 (Section 173), you can register a Zero FIR at any police station regardless of where the incident occurred.',
      example:
          'If an incident happened while travelling in another city, you can still report it at your nearest station.',
      check: KnowledgeCheck(
        question: 'Can a woman file a Zero FIR at any police station?',
        options: ['Yes, anywhere', 'Only at her home city', 'Only in court'],
        correctIndex: 0,
        explanation:
            'Section 173 of BNSS allows registering an FIR at any police station, which is then transferred to the concerned station.',
      ),
    ),
    Lesson(
      id: 'adv_pwdva_orders',
      level: LearningLevel.advanced,
      title: 'Understanding Relief Orders Under PWDVA',
      duration: '6 min',
      summary:
          'Courts can grant protection (s. 18), residence (s. 19), monetary relief (s. 20), and compensation (s. 22) orders to ensure safety.',
      example:
          'A residence order can prevent an abuser from entering your safe living area or forcing you out of the shared household.',
      check: KnowledgeCheck(
        question: 'Does PWDVA protect against economic and emotional abuse?',
        options: ['Yes', 'No, only physical', 'Only after divorce'],
        correctIndex: 0,
        explanation:
            'Section 3 of PWDVA covers physical, sexual, verbal, emotional, and economic abuse.',
      ),
    ),
  ];

  static String levelLabel(LearningLevel level) => switch (level) {
        LearningLevel.beginner => 'Beginner',
        LearningLevel.intermediate => 'Intermediate',
        LearningLevel.advanced => 'Advanced',
      };
}

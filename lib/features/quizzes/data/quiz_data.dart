enum QuizDifficulty { beginner, intermediate, advanced }

class QuizQuestion {
  const QuizQuestion({
    required this.id,
    required this.difficulty,
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final String id;
  final QuizDifficulty difficulty;
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;
}

class QuizData {
  const QuizData._();

  static const List<QuizQuestion> questions = [
    QuizQuestion(
      id: 'q1',
      difficulty: QuizDifficulty.beginner,
      question: 'Which number is the 24/7 Women Helpline across India?',
      options: ['181', '1930', '108'],
      correctIndex: 0,
      explanation:
          '181 connects you directly to the 24/7 Women Helpline for support and guidance.',
    ),
    QuizQuestion(
      id: 'q2',
      difficulty: QuizDifficulty.beginner,
      question: 'Which Article prohibits discrimination on grounds of sex?',
      options: ['Article 15', 'Article 44', 'Article 51'],
      correctIndex: 0,
      explanation:
          'Article 15(1) prohibits discrimination based on sex, while 15(3) allows special laws for women.',
    ),
    QuizQuestion(
      id: 'q3',
      difficulty: QuizDifficulty.beginner,
      question: 'Which number is used to report cyber crime quickly?',
      options: ['112', '1930', '181'],
      correctIndex: 1,
      explanation:
          '1930 is the National Cyber Crime Helpline alongside cybercrime.gov.in.',
    ),
    QuizQuestion(
      id: 'q4',
      difficulty: QuizDifficulty.intermediate,
      question:
          'Under the POSH Act, when must an employer set up an Internal Committee (IC)?',
      options: [
        '5 or more employees',
        '10 or more employees',
        '50 or more employees',
      ],
      correctIndex: 1,
      explanation:
          'Section 4 of the POSH Act requires an Internal Committee at every workplace with 10+ employees.',
    ),
    QuizQuestion(
      id: 'q5',
      difficulty: QuizDifficulty.intermediate,
      question: 'What does a Zero FIR under BNSS Section 173 mean?',
      options: [
        'No fee is charged',
        'It can be filed at any police station regardless of location',
        'Only a court can accept it',
      ],
      correctIndex: 1,
      explanation:
          'A Zero FIR can be registered at any police station and is then transferred to the concerned jurisdiction.',
    ),
    QuizQuestion(
      id: 'q6',
      difficulty: QuizDifficulty.advanced,
      question:
          'Which of these is covered under the definition of domestic violence in PWDVA, 2005 (Section 3)?',
      options: [
        'Only physical harm',
        'Physical, sexual, verbal, emotional, and economic abuse',
        'Only physical and financial harm',
      ],
      correctIndex: 1,
      explanation:
          'Section 3 of PWDVA broadly protects against physical, sexual, verbal, emotional, and economic abuse.',
    ),
    QuizQuestion(
      id: 'q7',
      difficulty: QuizDifficulty.advanced,
      question:
          'Which law replaced the Indian Penal Code (IPC) effective 1 July 2024?',
      options: [
        'Bharatiya Nyaya Sanhita, 2023 (BNS)',
        'POSH Act, 2013',
        'Hindu Succession Act, 2005',
      ],
      correctIndex: 0,
      explanation:
          'The Bharatiya Nyaya Sanhita, 2023 (BNS) replaced the IPC, and BNSS replaced the CrPC from 1 July 2024.',
    ),
  ];

  static String difficultyLabel(QuizDifficulty difficulty) =>
      switch (difficulty) {
        QuizDifficulty.beginner => 'Beginner',
        QuizDifficulty.intermediate => 'Intermediate',
        QuizDifficulty.advanced => 'Advanced',
      };
}

import 'package:flutter_test/flutter_test.dart';
import 'package:womenscope/features/articles/data/legal_articles_data.dart';
import 'package:womenscope/features/indian_laws/data/indian_laws_data.dart';
import 'package:womenscope/features/learning_centre/data/learning_paths_data.dart';
import 'package:womenscope/features/legal_rights/data/legal_rights_data.dart';
import 'package:womenscope/features/quizzes/data/quiz_data.dart';
import 'package:womenscope/features/resources/data/legal_resources_data.dart';
import 'package:womenscope/features/scenarios/data/scenarios_data.dart';

void main() {
  test('Legal rights categories have bilingual titles and key points', () {
    expect(LegalRightsData.categories, isNotEmpty);
    for (final c in LegalRightsData.categories) {
      expect(c.title.trim(), isNotEmpty);
      expect(c.tamilTitle.trim(), isNotEmpty);
      expect(c.summary.trim(), isNotEmpty);
      expect(c.keyPoints, isNotEmpty);
    }
  });

  test('Indian laws cite HTTPS official sources and include provisions', () {
    expect(IndianLawsData.laws, isNotEmpty);
    for (final law in IndianLawsData.laws) {
      expect(law.sourceUrl.startsWith('https://'), isTrue);
      expect(law.provisions, isNotEmpty);
    }
  });

  test('Legal resources use HTTPS links and include verification dates', () {
    expect(LegalResourcesData.resources, isNotEmpty);
    for (final r in LegalResourcesData.resources) {
      expect(r.url.startsWith('https://'), isTrue);
      expect(r.lastVerified.trim(), isNotEmpty);
    }
  });

  test('Articles, scenarios, lessons, and quizzes have valid integrity', () {
    expect(LegalArticlesData.articles, isNotEmpty);
    expect(ScenariosData.scenarios, isNotEmpty);

    for (final l in LearningPathsData.lessons) {
      expect(l.check.correctIndex, inInclusiveRange(0, l.check.options.length - 1));
    }

    for (final q in QuizData.questions) {
      expect(q.correctIndex, inInclusiveRange(0, q.options.length - 1));
      expect(q.explanation.trim(), isNotEmpty);
    }
  });
}

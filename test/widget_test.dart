import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:womenscope/app/app.dart';

void main() {
  testWidgets('WomenScope renders home screen', (tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: WomenScopeApp(),
      ),
    );

    expect(find.text('WomenScope'), findsOneWidget);
    expect(find.text('Project Foundation Ready'), findsOneWidget);
  });
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:womenscope/core/theme/app_theme.dart';
import 'package:womenscope/core/widgets/ws_accessibility_helpers.dart';
import 'package:womenscope/core/widgets/ws_buttons.dart';

void main() {
  testWidgets('WsPrimaryButton meets minimum touch target height',
      (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: Center(
              child: WsPrimaryButton(
                label: 'Continue',
                onPressed: () {},
              ),
            ),
          ),
        ),
      ),
    );

    final size = tester.getSize(find.byType(ElevatedButton));
    expect(size.height, greaterThanOrEqualTo(48));
  });

  testWidgets('WsStatusBanner renders icon and text at 1.4x text scale',
      (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: const MediaQuery(
          data: MediaQueryData(textScaler: TextScaler.linear(1.4)),
          child: Scaffold(
            body: Padding(
              padding: EdgeInsets.all(16),
              child: WsStatusBanner(
                type: WsBannerType.error,
                message: 'Please enter a valid email address.',
              ),
            ),
          ),
        ),
      ),
    );

    expect(find.byIcon(Icons.error_outline_rounded), findsOneWidget);
    expect(find.text('Please enter a valid email address.'), findsOneWidget);
  });
}

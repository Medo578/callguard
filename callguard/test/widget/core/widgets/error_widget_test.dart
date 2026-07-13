import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:callguard/core/widgets/error_widget.dart';

void main() {
  testWidgets('AppErrorWidget renders error message', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: AppErrorWidget(message: 'Something went wrong')),
      ),
    );

    expect(find.text('Something went wrong'), findsOneWidget);
    expect(find.byIcon(Icons.error_outline), findsOneWidget);
  });

  testWidgets('retry button appears when onRetry is provided', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: AppErrorWidget(message: 'Error occurred', onRetry: () {}),
        ),
      ),
    );

    expect(find.text('Try Again'), findsOneWidget);
    expect(find.byIcon(Icons.refresh), findsOneWidget);
  });

  testWidgets('retry button is absent when onRetry is null', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: AppErrorWidget(message: 'Error occurred')),
      ),
    );

    expect(find.text('Try Again'), findsNothing);
  });

  testWidgets('retry callback is called when tapped', (tester) async {
    var retried = false;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: AppErrorWidget(
            message: 'Error occurred',
            onRetry: () => retried = true,
          ),
        ),
      ),
    );

    await tester.tap(find.text('Try Again'));
    expect(retried, isTrue);
  });

  testWidgets('AppErrorWidget renders with custom icon', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: AppErrorWidget(
            message: 'Error',
            icon: Icons.warning_amber_rounded,
          ),
        ),
      ),
    );

    expect(find.byIcon(Icons.warning_amber_rounded), findsOneWidget);
  });
}

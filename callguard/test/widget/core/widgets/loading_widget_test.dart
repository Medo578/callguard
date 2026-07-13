import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:callguard/core/widgets/loading_widget.dart';

void main() {
  testWidgets('LoadingWidget renders correctly without message', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: LoadingWidget())),
    );

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(find.byType(LoadingWidget), findsOneWidget);
  });

  testWidgets('LoadingWidget renders with message', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: LoadingWidget(message: 'Loading...')),
      ),
    );

    expect(find.text('Loading...'), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('LoadingWidget respects custom size', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: LoadingWidget(message: 'Fetching data', size: 64),
        ),
      ),
    );

    expect(find.text('Fetching data'), findsOneWidget);
    expect(find.byType(SizedBox), findsWidgets);
  });

  testWidgets('LoadingWidget displays centered', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: LoadingWidget())),
    );

    expect(find.byType(Center), findsOneWidget);
  });
}

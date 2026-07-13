import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:callguard/features/search/presentation/widgets/search_bar_widget.dart';

Widget createTestApp({
  ValueChanged<String>? onSearch,
  VoidCallback? onClear,
  bool isLoading = false,
  String? initialValue,
}) {
  return MaterialApp(
    home: Scaffold(
      body: SearchBarWidget(
        onSearch: onSearch ?? (_) {},
        onClear: onClear,
        isLoading: isLoading,
        initialValue: initialValue,
      ),
    ),
  );
}

void main() {
  testWidgets('SearchBarWidget renders', (tester) async {
    await tester.pumpWidget(createTestApp());

    expect(find.byType(TextField), findsOneWidget);
    expect(find.byType(SearchBarWidget), findsOneWidget);
    expect(find.text('Phone number'), findsOneWidget);
  });

  testWidgets('SearchBarWidget input field accepts text', (tester) async {
    var searched = '';
    await tester.pumpWidget(createTestApp(onSearch: (v) => searched = v));

    await tester.enterText(find.byType(TextField), '+12125551234');
    await tester.pump();

    final textField = tester.widget<TextField>(find.byType(TextField));
    expect(textField.controller?.text, '+12125551234');
  });

  testWidgets('SearchBarWidget shows clear button when text is entered', (
    tester,
  ) async {
    await tester.pumpWidget(createTestApp());

    await tester.enterText(find.byType(TextField), '123');
    await tester.pump();

    expect(find.byIcon(Icons.clear_rounded), findsOneWidget);
  });

  testWidgets('SearchBarWidget shows loading indicator when isLoading', (
    tester,
  ) async {
    await tester.pumpWidget(createTestApp(isLoading: true));

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('SearchBarWidget shows paste button', (tester) async {
    await tester.pumpWidget(createTestApp());

    expect(find.byIcon(Icons.content_paste_rounded), findsOneWidget);
  });

  testWidgets('SearchBarWidget shows validation hint when invalid text entered', (
    tester,
  ) async {
    await tester.pumpWidget(createTestApp());

    await tester.enterText(find.byType(TextField), 'ab');
    await tester.pump();

    expect(find.text('Number too short'), findsOneWidget);
  });

  testWidgets('SearchBarWidget shows valid number hint for valid number', (
    tester,
  ) async {
    await tester.pumpWidget(createTestApp());

    await tester.enterText(find.byType(TextField), '+12125551234');
    await tester.pump();

    expect(find.text('Valid number'), findsOneWidget);
  });

  testWidgets('SearchBarWidget calls onClear when clear button is tapped', (
    tester,
  ) async {
    var cleared = false;
    await tester.pumpWidget(createTestApp(onClear: () => cleared = true));

    await tester.enterText(find.byType(TextField), '123');
    await tester.pump();

    await tester.tap(find.byIcon(Icons.clear_rounded));
    expect(cleared, isTrue);
  });

  testWidgets('SearchBarWidget displays initial value', (tester) async {
    await tester.pumpWidget(createTestApp(initialValue: '+12125551234'));
    await tester.pump();

    expect(find.text('+12125551234'), findsOneWidget);
  });
}

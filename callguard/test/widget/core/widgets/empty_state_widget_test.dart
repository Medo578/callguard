import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:callguard/core/widgets/empty_state_widget.dart';

void main() {
  testWidgets('EmptyStateWidget renders title and subtitle', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: EmptyStateWidget(
            title: 'No items',
            subtitle: 'Add some items to get started',
          ),
        ),
      ),
    );

    expect(find.text('No items'), findsOneWidget);
    expect(find.text('Add some items to get started'), findsOneWidget);
    expect(find.byIcon(Icons.inbox_outlined), findsOneWidget);
  });

  testWidgets('EmptyStateWidget renders title without subtitle', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: EmptyStateWidget(title: 'Nothing here')),
      ),
    );

    expect(find.text('Nothing here'), findsOneWidget);
  });

  testWidgets('EmptyStateWidget action button appears when provided', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: EmptyStateWidget(
            title: 'No items',
            actionLabel: 'Add Item',
            onAction: () {},
          ),
        ),
      ),
    );

    expect(find.text('Add Item'), findsOneWidget);
    expect(find.byType(FilledButton), findsOneWidget);
  });

  testWidgets('EmptyStateWidget action button is absent when not provided', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: EmptyStateWidget(title: 'No items'),
        ),
      ),
    );

    expect(find.byType(FilledButton), findsNothing);
  });

  testWidgets('EmptyStateWidget action callback fires', (tester) async {
    var actioned = false;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: EmptyStateWidget(
            title: 'No items',
            actionLabel: 'Add',
            onAction: () => actioned = true,
          ),
        ),
      ),
    );

    await tester.tap(find.text('Add'));
    expect(actioned, isTrue);
  });

  testWidgets('EmptyStateWidget renders with custom icon', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: EmptyStateWidget(
            title: 'Empty',
            icon: Icons.search_off,
          ),
        ),
      ),
    );

    expect(find.byIcon(Icons.search_off), findsOneWidget);
  });
}

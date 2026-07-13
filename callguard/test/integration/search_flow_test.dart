import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:callguard/features/search/presentation/providers/search_provider.dart';
import 'package:callguard/features/search/presentation/screens/search_screen.dart';

class FakeSearchNotifier extends StateNotifier<SearchState> {
  FakeSearchNotifier() : super(const SearchState());

  @override
  Future<void> search(String phone) async {
    if (phone.isEmpty) {
      state = state.copyWith(
        status: SearchStateStatus.initial,
        clearResult: true,
      );
      return;
    }

    state = state.copyWith(
      status: SearchStateStatus.loading,
      currentQuery: phone,
      clearResult: true,
    );

    await Future.delayed(const Duration(milliseconds: 50));

    if (phone == '+12125551234') {
      state = state.copyWith(
        status: SearchStateStatus.loaded,
        result: null,
      );
    } else {
      state = state.copyWith(
        status: SearchStateStatus.notFound,
      );
    }
  }

  @override
  void clear() {
    state = const SearchState();
  }

  Future<void> loadHistory() async {}

  Future<void> clearHistory() async {}
}

Widget createSearchScreen() {
  return ProviderScope(
    overrides: [
      searchProvider.overrideWith((ref) => FakeSearchNotifier()),
    ],
    child: MaterialApp(
      home: const SearchScreen(),
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.blue,
      ),
    ),
  );
}

void main() {
  testWidgets('search screen renders', (tester) async {
    await tester.pumpWidget(createSearchScreen());
    expect(find.byType(SearchScreen), findsOneWidget);
  });

  testWidgets('search bar is present', (tester) async {
    await tester.pumpWidget(createSearchScreen());
    expect(find.byType(TextField), findsWidgets);
  });

  testWidgets('search transitions to loading state', (tester) async {
    await tester.pumpWidget(createSearchScreen());

    final textFields = find.byType(TextField);
    await tester.enterText(textFields.first, '+12125551234');
    await tester.testTextInput.receiveAction(TextInputAction.search);
    await tester.pump();

    expect(find.text('Searching...'), findsOneWidget);
  });

  testWidgets('search shows not found for unknown number', (tester) async {
    await tester.pumpWidget(createSearchScreen());

    final textFields = find.byType(TextField);
    await tester.enterText(textFields.first, '+447911123456');
    await tester.testTextInput.receiveAction(TextInputAction.search);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.text('Number Not Found'), findsOneWidget);
  });
}

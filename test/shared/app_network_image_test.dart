import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:bernovich/shared/index.dart';
import 'package:bernovich/widgets/index.dart';

void main() {
  testWidgets('AppNetworkImage renders fallback icon on empty URL',
      (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: AppNetworkImage(imageUrl: '', width: 60, height: 60),
        ),
      ),
    );
    expect(find.byIcon(Icons.image_not_supported_outlined), findsOneWidget);
  });

  testWidgets('AsyncStateBuilder shows loader, then data, and error view',
      (tester) async {
    final dataCompleter = Completer<String>();
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: AsyncStateBuilder<String>(
            future: dataCompleter.future,
            builder: (_, value) => Text(value),
          ),
        ),
      ),
    );
    expect(find.byType(AppLoader), findsOneWidget);

    dataCompleter.complete('Готово');
    await tester.pumpAndSettle();
    expect(find.text('Готово'), findsOneWidget);

    final errorCompleter = Completer<String>();
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: AsyncStateBuilder<String>(
            future: errorCompleter.future,
            builder: (_, value) => Text(value),
          ),
        ),
      ),
    );
    errorCompleter.completeError(Exception('boom'));
    await tester.pumpAndSettle();
    expect(find.byType(AppErrorView), findsOneWidget);
  });
}

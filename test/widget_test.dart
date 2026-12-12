import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice101/app/theme/app_theme.dart';
import 'package:notice101/features/notices/presentation/widgets/notices_skeleton.dart';

void main() {
  testWidgets('loading skeleton shows five placeholder rows', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: const Scaffold(body: NoticesSkeleton(semanticLabel: 'Loading')),
      ),
    );

    expect(find.byType(NoticeSkeletonRow), findsNWidgets(5));
  });
}

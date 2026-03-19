import 'package:finance_ai/features/upload/presentation/widgets/file_preview_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('shows bank icon for OFX files', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: FilePreviewWidget(
            fileName: 'statement.ofx',
            fileType: 'ofx',
            onRemove: _noop,
          ),
        ),
      ),
    );

    expect(find.byIcon(Icons.account_balance), findsOneWidget);
  });
}

void _noop() {}

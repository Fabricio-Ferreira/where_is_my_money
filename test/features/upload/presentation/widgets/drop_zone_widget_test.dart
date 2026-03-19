import 'package:finance_ai/features/upload/presentation/widgets/drop_zone_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('shows OFX in supported file types message', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: DropZoneWidget(
            onFileSelected:
                (String fileName, dynamic fileBytes, String fileType) {},
          ),
        ),
      ),
    );

    expect(find.textContaining('.OFX'), findsOneWidget);
  });
}

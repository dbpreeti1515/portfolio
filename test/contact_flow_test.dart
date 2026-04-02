import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:preeti_portfolio/features/home/widgets/contact_section.dart';

void main() {
  testWidgets('Contact form contains required fields and submit button', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: SingleChildScrollView(
            child: ContactSection(),
          ),
        ),
      ),
    );

    // Verify Title is present
    expect(find.text('Get In Touch'), findsOneWidget);

    // Verify input fields are present
    expect(find.widgetWithText(TextField, 'Name'), findsOneWidget);
    expect(find.widgetWithText(TextField, 'Email'), findsOneWidget);
    expect(find.widgetWithText(TextField, 'Message'), findsOneWidget);

    // Verify button is present
    expect(find.widgetWithText(ElevatedButton, 'Send Message'), findsOneWidget);
    
    // We can simulate entering text
    await tester.enterText(find.widgetWithText(TextField, 'Name'), 'Test User');
    await tester.enterText(find.widgetWithText(TextField, 'Message'), 'Hello World');
    
    // Tap the send button with missing email
    await tester.tap(find.widgetWithText(ElevatedButton, 'Send Message'));
    await tester.pump(); // trigger frame
    
    // Verify Validation SnackBar is shown
    expect(find.text('Please fill all fields.'), findsOneWidget);
  });
}

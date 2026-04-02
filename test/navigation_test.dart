import 'package:flutter_test/flutter_test.dart';
import 'package:preeti_portfolio/main.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  testWidgets('Navigation smoke test - ensures main sections render', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(
      const ProviderScope(
        child: PreetiPortfolioApp(),
      ),
    );

    // Initial pump (avoid pumpAndSettle due to infinite AnimatedBackground)
    await tester.pump(const Duration(seconds: 2));

    // Verify Hero Section text is present
    expect(find.text('View Projects'), findsOneWidget);
    expect(find.text('Download Resume'), findsOneWidget);

    // Verify Section headers exist in the scrollable view
    expect(find.text('About Me'), findsOneWidget);
    expect(find.text('Experience'), findsOneWidget);
    expect(find.text('Featured Projects'), findsOneWidget);
    expect(find.text('Get In Touch'), findsOneWidget);
  });
}

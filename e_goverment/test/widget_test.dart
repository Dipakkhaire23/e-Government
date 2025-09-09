import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:e_goverment/main.dart';

void main() {
  testWidgets('Login → Register → Forgot Password navigation test',
          (WidgetTester tester) async {
        // Load the app with initial route as Login
        await tester.pumpWidget(MyApp(initialRoute: '/login'));

        // Verify login page is visible
        expect(find.text('Login'), findsOneWidget);
        expect(find.byKey(Key('emailField')), findsOneWidget);
        expect(find.byKey(Key('passwordField')), findsOneWidget);

        // Test navigation to Register page
        await tester.tap(find.byKey(Key('registerLink')));
        await tester.pumpAndSettle();
        expect(find.text('Register'), findsOneWidget);

        // Go back to Login page
        await tester.pageBack();
        await tester.pumpAndSettle();

        // Test navigation to Forgot Password page
        await tester.tap(find.byKey(Key('forgotLink')));
        await tester.pumpAndSettle();
        expect(find.text('Forgot Password'), findsOneWidget);
      });
}

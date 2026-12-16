// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:worthit/main.dart';
import 'package:worthit/state/workspace_state.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  testWidgets('Landing -> Onboarding -> Dashboard flow works on desktop', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1440, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    final workspace = WorkspaceState();
    await tester.pumpWidget(WorthItApp(workspace: workspace));
    await tester.pumpAndSettle();

    expect(find.text('Good work deserves fair pay.'), findsOneWidget);
    expect(find.text('Product'), findsAtLeastNWidgets(1));
    expect(find.text('How it works'), findsAtLeastNWidgets(1));
    expect(find.text('For agencies'), findsAtLeastNWidgets(1));
    expect(find.text('Sign in'), findsOneWidget);
    expect(find.text('Get started'), findsAtLeastNWidgets(1));

    // Navigate to onboarding
    await tester.tap(find.text('Get started').first);
    await tester.pumpAndSettle();

    expect(find.text('How do you work?'), findsOneWidget);
    expect(find.text('Agency or team'), findsOneWidget);
    expect(find.text('Independent professional'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Alder Digital Studio');
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    // Dashboard should show workspace name and empty state
    expect(find.text('Alder Digital Studio'), findsAtLeastNWidgets(1));
    expect(find.text('No projects yet'), findsOneWidget);
    expect(find.text('Contracted revenue'), findsOneWidget);

    // Toggle sample preview data
    await tester.tap(find.text('Preview sample data'));
    await tester.pumpAndSettle();

    expect(find.text('Sample preview'), findsOneWidget);
    expect(find.text('Northstar Logistics'), findsOneWidget);

    // Verify sidebar navigation
    await tester.tap(find.text('Clients'));
    await tester.pumpAndSettle();
    expect(
      find.text('Client accounts and contracted engagements.'),
      findsOneWidget,
    );

    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();
    expect(find.text('Sample workspace preview'), findsOneWidget);
  });

  testWidgets('Mobile viewport renders without overflow', (tester) async {
    tester.view.physicalSize = const Size(400, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    final workspace = WorkspaceState();
    await tester.pumpWidget(WorthItApp(workspace: workspace));
    await tester.pumpAndSettle();

    expect(find.text('Good work deserves fair pay.'), findsOneWidget);

    await tester.tap(find.text('Get started').first);
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'Solo Studio');
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    expect(find.text('Overview'), findsOneWidget);
    expect(find.text('No projects yet'), findsOneWidget);
  });
}

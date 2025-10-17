import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:profile_card_app/main.dart'; 
void main() {
  testWidgets('Profile Card displays expected information', (WidgetTester tester) async {
    // 1. Build the ProfileCardApp and trigger a frame.
    await tester.pumpWidget(ProfileCardApp());

    // 2. Verify that the main text elements are displayed.

    // Check for the AppBar title
    expect(
      find.text('My Profile Card'),
      findsOneWidget,
      reason: 'Should find the AppBar title "My Profile Card"',
    );

    // Check for the name
    expect(
      find.text('Mercy Azairwe'),
      findsOneWidget,
      reason: 'Should find the name "Mercy Azairwe"',
    );

    // Check for the job title
    expect(
      find.text('Flutter Developer'),
      findsOneWidget,
      reason: 'Should find the job title "Flutter Developer"',
    );
    
    // Check for the contact icons
    expect(
      find.byIcon(Icons.phone),
      findsOneWidget,
      reason: 'Should find the phone icon',
    );
    expect(
      find.byIcon(Icons.email),
      findsOneWidget,
      reason: 'Should find the email icon',
    );

    // Check for the contact information
    expect(
      find.text('+256 757185014'),
      findsOneWidget,
      reason: 'Should find the phone number',
    );
    expect(
      find.text('aziirwemercy@gmail.com'),
      findsOneWidget,
      reason: 'Should find the email address',
    );
  });
}
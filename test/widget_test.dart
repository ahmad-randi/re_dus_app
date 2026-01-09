// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:re_dus_app/app.dart' show ReDusApp;

import 'package:re_dus_app/main.dart'; // pastikan nama project benar

void main() {
  testWidgets('App loads correctly', (WidgetTester tester) async {
    // Memuat aplikasi
    await tester.pumpWidget(const ReDusApp());

    // Mengecek apakah title AppBar muncul
    expect(find.text('RE-DUS — Waste Collection'), findsOneWidget);

    // Mengecek apakah tab navigation muncul
    expect(find.byIcon(Icons.list), findsOneWidget);
    expect(find.byIcon(Icons.add_box), findsOneWidget);
    expect(find.byIcon(Icons.bar_chart), findsOneWidget);
  });
}
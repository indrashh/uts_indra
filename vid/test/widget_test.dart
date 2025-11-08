// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
// Ganti 'nama_proyek_anda' dengan nama folder proyek Anda (jika beda)
import 'package:vid/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    // --- PERUBAHAN DI SINI: GANTI MyApp() MENJADI VidProApp() ---
    await tester.pumpWidget(const VidProApp());

    // Verifikasi bahwa aplikasi dimulai di halaman login (mencari judul)
    expect(find.text('Selamat Datang di VidPro'), findsOneWidget);
  });
}

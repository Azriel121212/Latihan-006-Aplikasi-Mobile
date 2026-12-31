import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:pertemuan_6/main.dart';

void main() {
  testWidgets('menampilkan profil dan menolak nama kosong', (tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Profil Pengguna'), findsOneWidget);
    expect(find.text('Edit Profil'), findsOneWidget);
    expect(find.text('Pengalaman Kerja'), findsOneWidget);
    expect(find.byIcon(Icons.add), findsNothing);

    await tester.tap(find.text('Edit Profil'));
    await tester.pumpAndSettle();
    expect(find.text('Edit Nama Profil'), findsOneWidget);

    await tester.enterText(find.byType(TextField), '   ');
    await tester.tap(find.text('Simpan'));
    await tester.pumpAndSettle();

    expect(find.text('Nama tidak boleh kosong.'), findsOneWidget);
    expect(find.text('Edit Nama Profil'), findsOneWidget);

    await tester.enterText(find.byType(TextField), '  Nama Baru  ');
    await tester.tap(find.text('Simpan'));
    await tester.pumpAndSettle();

    expect(find.text('Nama Baru'), findsOneWidget);
    expect(find.text('Edit Nama Profil'), findsNothing);
  });

  testWidgets('batal tidak mengubah nama', (tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.text('Edit Profil'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Nama Lain');
    await tester.tap(find.text('Batal'));
    await tester.pumpAndSettle();

    expect(find.text('Nama Lain'), findsNothing);
    expect(find.text('Edit Profil'), findsOneWidget);
  });
}

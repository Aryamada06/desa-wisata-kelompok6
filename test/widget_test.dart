import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:desa_wisata_app/controllers/wisata_controller.dart';
import 'package:desa_wisata_app/main.dart';

void main() {
  testWidgets('Aplikasi 3 modul Desa Wisata tampil lengkap', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final controller = WisataController();
    await controller.load();

    await tester.pumpWidget(DesaWisataApp(controller: controller));
    expect(find.text('Desa Wisata - Kelompok 6'), findsOneWidget);
    expect(find.text('Paket & Sesi'), findsOneWidget);
    expect(find.text('Booking'), findsOneWidget);
    expect(find.text('Pemandu & Ulasan'), findsOneWidget);
  });
}

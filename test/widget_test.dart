import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:desa_wisata_app/controllers/wisata_controller.dart';
import 'package:desa_wisata_app/main.dart';

void main() {
  testWidgets('nama aplikasi dan ketiga modul tampil', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final controller = WisataController();
    await controller.load();

    await tester.pumpWidget(DesaWisataApp(controller: controller));
    expect(find.text('Tandang'), findsOneWidget);
    expect(find.text('Paket & Sesi'), findsOneWidget);
    expect(find.text('Booking'), findsOneWidget);
    expect(find.text('Pemandu & Ulasan'), findsOneWidget);
  });
}

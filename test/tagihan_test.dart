import 'package:flutter_test/flutter_test.dart';
import 'package:catatbayar/models/tagihan.dart';

void main() {
  test('toMap dan fromMap menghasilkan data yang sama', () {
    final asli = Tagihan(
      id: 1,
      nama: 'Wifi',
      kategori: 'Internet',
      nominal: 150000,
      tanggalJatuhTempo: DateTime(2026, 12, 25),
      sudahBayar: true,
      catatan: 'Bulanan',
    );

    final hasil = Tagihan.fromMap(asli.toMap());

    expect(hasil.id, 1);
    expect(hasil.nama, 'Wifi');
    expect(hasil.nominal, 150000);
    expect(hasil.tanggalJatuhTempo, DateTime(2026, 12, 25));
    expect(hasil.sudahBayar, true);
  });
}
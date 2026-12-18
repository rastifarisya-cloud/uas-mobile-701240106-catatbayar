class Tagihan {
  final int? id;
  final String nama;
  final String kategori;
  final int nominal;
  final DateTime tanggalJatuhTempo;
  final bool sudahBayar;
  final String catatan;

  Tagihan({
    this.id,
    required this.nama,
    required this.kategori,
    required this.nominal,
    required this.tanggalJatuhTempo,
    this.sudahBayar = false,
    this.catatan = '',
  });

  // Objek -> Map (untuk disimpan ke SQLite)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nama': nama,
      'kategori': kategori,
      'nominal': nominal,
      'tanggal_jatuh_tempo': tanggalJatuhTempo.toIso8601String(),
      'sudah_bayar': sudahBayar ? 1 : 0,
      'catatan': catatan,
    };
  }

  // Map -> Objek (untuk dibaca dari SQLite)
  factory Tagihan.fromMap(Map<String, dynamic> map) {
    return Tagihan(
      id: map['id'] as int?,
      nama: map['nama'] as String,
      kategori: map['kategori'] as String,
      nominal: map['nominal'] as int,
      tanggalJatuhTempo: DateTime.parse(map['tanggal_jatuh_tempo'] as String),
      sudahBayar: (map['sudah_bayar'] as int) == 1,
      catatan: (map['catatan'] as String?) ?? '',
    );
  }
}
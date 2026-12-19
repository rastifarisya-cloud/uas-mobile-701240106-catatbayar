import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/tagihan.dart';

class TagihanCard extends StatelessWidget {
  final Tagihan tagihan;
  final VoidCallback? onTap;

  const TagihanCard({super.key, required this.tagihan, this.onTap});

  @override
  Widget build(BuildContext context) {
    final rupiah = NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp ',
      decimalDigits: 0,
    );
    final tanggal = DateFormat('dd/MM/yyyy').format(tagihan.tanggalJatuhTempo);

    return Card(
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(
          child: Icon(tagihan.sudahBayar ? Icons.check : Icons.receipt_long),
        ),
        title: Text(tagihan.nama),
        subtitle: Text('${tagihan.kategori} • Jatuh tempo $tanggal'),
        trailing: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              rupiah.format(tagihan.nominal),
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            Text(tagihan.sudahBayar ? 'Lunas' : 'Belum bayar'),
          ],
        ),
      ),
    );
  }
}
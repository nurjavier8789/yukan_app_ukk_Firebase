import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';

class KantinFirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // 1. CREATE: Menambahkan data awal ke koleksi Firestore
  Future<void> tambahDataAwal() async {
    await _db.collection('users').doc('USR01').set({
      'id_user': 'USR01',
      'username': 'javier_siswa',
      'password': 'hashed_pass_01',
      'role': 'siswa',
    });

    await _db.collection('siswa').doc('SIS01').set({
      'id_siswa': 'SIS01',
      'id_user': 'USR01',
      'nama_siswa': 'Nur Javier Prasetyo',
      'kelas': 'XII-RPL-1',
      'no_telp': '081234567890',
    });

    await _db.collection('stan').doc('STN01').set({
      'id_stan': 'STN01',
      'id_user': 'USR03',
      'nama_stan': 'Kantin Bu Sri',
      'nama_pemilik': 'Ibu Sri Wahyuni',
      'jam_operasional': '07:00-15:00',
      'kode_qris': 'QRIS-STN01-BUSRI-2026',
    });

    await _db.collection('menu').doc('MNU01').set({
      'id_menu': 'MNU01',
      'id_stan': 'STN01',
      'nama_menu': 'Nasi Goreng Spesial',
      'harga': 15000,
      'kategori': 'Makanan',
    });

    await _db.collection('menu').doc('MNU02').set({
      'id_menu': 'MNU02',
      'id_stan': 'STN01',
      'nama_menu': 'Es Teh Manis',
      'harga': 4000,
      'kategori': 'Minuman',
    });

    await _db.collection('diskon').doc('DSC01').set({
      'id_diskon': 'DSC01',
      'id_stan': 'STN01',
      'nama_diskon': 'Promo Jumat Berkah',
      'persentase_potongan': 10,
      'tgl_berlaku': '2026-12-18',
    });

    await _db.collection('orders').doc('ORD-20261212-01').set({
      'id_order': 'ORD-20261212-01',
      'id_siswa': 'SIS01',
      'id_stan': 'STN01',
      'tgl_transaksi': '2026-12-12T09:30:00Z',
      'total_bayar': 19000,
      'status_pesanan': 'Menunggu Pembayaran',
      'items': [
        {
          'id_detail': 'DET-001',
          'id_menu': 'MNU01',
          'nama_menu': 'Nasi Goreng Spesial',
          'qty': 1,
          'subtotal': 15000,
          'catatan': 'Pedas sedang, tanpa acar',
        },
        {
          'id_detail': 'DET-002',
          'id_menu': 'MNU02',
          'nama_menu': 'Es Teh Manis',
          'qty': 1,
          'subtotal': 4000,
          'catatan': 'Es batu sedikit',
        }
      ],
    });

    debugPrint('[CREATE] Seluruh data master dan transaksi berhasil disimpan.');
  }

  // 2. READ: Membaca daftar menu dari koleksi menu
  Future<void> bacaDaftarMenu() async {
    final snapshot = await _db.collection('menu').get();
    debugPrint('[READ] Daftar Menu Kantin:');
    for (var doc in snapshot.docs) {
      debugPrint(' - ${doc.id}: ${doc['nama_menu']} (Rp ${doc['harga']})');
    }
  }

  // 3. UPDATE: Memperbarui status pesanan pada koleksi orders
  Future<void> updateStatusOrder(String idOrder, String statusBaru) async {
    await _db.collection('orders').doc(idOrder).update({
      'status_pesanan': statusBaru,
    });
    debugPrint('[UPDATE] Status pesanan $idOrder diubah menjadi: $statusBaru');
  }

  // 4. DELETE: Menghapus dokumen menu berdasarkan ID
  Future<void> hapusMenu(String idMenu) async {
    await _db.collection('menu').doc(idMenu).delete();
    debugPrint('[DELETE] Dokumen menu $idMenu berhasil dihapus.');
  }

  // 5. AGGREGATES: Menghitung jumlah, total pendapatan, dan rata-rata transaksi selesai
  Future<void> jalankanAgregasiPenjualan() async {
    final AggregateQuerySnapshot hasilAgregasi = await _db
        .collection('orders')
        .where('status_pesanan', isEqualTo: 'Selesai')
        .aggregate(
          count(),
          sum('total_bayar'),
          average('total_bayar'),
        )
        .get();

    debugPrint('[AGGREGATE] Rekapitulasi Transaksi Selesai:');
    debugPrint(' - Total Jumlah Pesanan : ${hasilAgregasi.count}');
    debugPrint(' - Total Pendapatan     : Rp ${hasilAgregasi.getSum('total_bayar')}');
    debugPrint(' - Rata-rata Transaksi  : Rp ${hasilAgregasi.getAverage('total_bayar')}');
  }
}

import 'package:flutter/material.dart';
import 'model/feedback_item.dart';

class FeedbackDetailPage extends StatelessWidget {
  final FeedbackItem item;

  const FeedbackDetailPage({
    super.key,
    required this.item,
  }); // ✅ tambahkan super.key

  void _confirmDelete(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Hapus Feedback'),
        content: const Text('Apakah Anda yakin ingin menghapus feedback ini?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx); // Tutup dialog
              Navigator.pop(
                context,
                true,
              ); // Kembalikan ke halaman sebelumnya (hapus)
            },
            child: const Text('Hapus', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Feedback')),
      body: Padding(
        padding: const EdgeInsets.all(14.0),
        child: ListView(
          children: [
            _buildInfoTile('Nama', item.name),
            _buildInfoTile('NIM', item.nim),
            _buildInfoTile('Fakultas', item.faculty),
            _buildInfoTile(
              'Fasilitas yang Dinilai',
              item.facilities.join(', '),
            ),
            _buildInfoTile('Nilai Kepuasan', item.satisfaction.toString()),
            _buildInfoTile('Jenis Feedback', item.feedbackType),
            _buildInfoTile('Pesan Tambahan', item.message),
            _buildInfoTile(
              'Status Setuju',
              item.agreed ? 'Setuju' : 'Tidak Setuju',
            ),

            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => Navigator.pop(context, false),
                    icon: const Icon(Icons.arrow_back),
                    label: const Text('Kembali'),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        vertical: 12,
                        horizontal: 8,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => _confirmDelete(context),
                    icon: const Icon(Icons.delete),
                    label: const Text('Hapus'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        vertical: 12,
                        horizontal: 8,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ✅ Helper method agar kode lebih bersih
  Widget _buildInfoTile(String title, String subtitle) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: ListTile(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
      ),
    );
  }
}

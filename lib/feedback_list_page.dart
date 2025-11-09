import 'package:flutter/material.dart';
import 'model/feedback_item.dart';
import 'feedback_detail_page.dart';

class FeedbackListPage extends StatefulWidget {
  final FeedbackItem? initialItem;
  final List<FeedbackItem>? initialList;

  const FeedbackListPage({super.key, this.initialItem, this.initialList});

  @override
  State<FeedbackListPage> createState() => _FeedbackListPageState();
}

class _FeedbackListPageState extends State<FeedbackListPage> {
  late List<FeedbackItem> _items;

  @override
  void initState() {
    super.initState();

    // ✅ Inisialisasi list feedback
    _items = List.from(widget.initialList ?? []);
    if (widget.initialItem != null) {
      _items.insert(0, widget.initialItem!);
    }
  }

  // 🔹 Buka detail feedback
  Future<void> _openDetail(FeedbackItem item) async {
    final bool? deleted = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => FeedbackDetailPage(item: item)),
    );

    if (!mounted) return;

    // Jika feedback dihapus di halaman detail
    if (deleted == true) {
      setState(() => _items.removeWhere((i) => i.id == item.id));
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Feedback berhasil dihapus')),
      );
    }
  }

  // 🔹 Hapus semua feedback
  void _deleteAllFeedback() {
    if (_items.isEmpty) return;

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Konfirmasi'),
        content: const Text('Yakin ingin menghapus semua feedback?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () {
              setState(() => _items.clear());
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Semua feedback telah dihapus')),
              );
            },
            child: const Text('Hapus', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  // 🔹 Kartu item feedback
  Widget _buildFeedbackCard(FeedbackItem item) {
    IconData iconData;
    Color iconColor;

    switch (item.feedbackType) {
      case 'Apresiasi':
        iconData = Icons.thumb_up;
        iconColor = Colors.green;
        break;
      case 'Saran':
        iconData = Icons.lightbulb;
        iconColor = Colors.blue;
        break;
      case 'Keluhan':
      default:
        iconData = Icons.report_problem;
        iconColor = Colors.red;
        break;
    }

    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: ListTile(
        leading: Icon(iconData, color: iconColor, size: 30),
        title: Text(
          item.name,
          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
        ),
        subtitle: Text('${item.faculty}\nNilai Kepuasan: ${item.satisfaction}'),
        isThreeLine: true,
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () => _openDetail(item),
      ),
    );
  }

  // 🔹 Build tampilan utama
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Feedback'),
        actions: [
          if (_items.isNotEmpty)
            IconButton(
              tooltip: 'Hapus semua feedback',
              icon: const Icon(Icons.delete_forever),
              onPressed: _deleteAllFeedback,
            ),
        ],
      ),

      body: _items.isEmpty
          ? const Center(
              child: Text(
                'Belum ada feedback.',
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            )
          : ListView.builder(
              itemCount: _items.length,
              itemBuilder: (ctx, idx) => _buildFeedbackCard(_items[idx]),
            ),

      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.popUntil(context, (route) => route.isFirst);
        },
        icon: const Icon(Icons.home),
        label: const Text('Kembali ke Beranda'),
        tooltip: 'Kembali ke halaman awal',
      ),
    );
  }
}

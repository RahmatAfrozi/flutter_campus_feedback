import 'package:flutter/material.dart';
import 'feedback_form_page.dart';
import 'feedback_list_page.dart';
import 'about_page.dart';
import 'model/feedback_item.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<FeedbackItem> _feedbacks = [];

  Future<void> _openForm() async {
    final FeedbackItem? result = await Navigator.push<FeedbackItem>(
      context,
      MaterialPageRoute(builder: (_) => const FeedbackFormPage()),
    );

    if (!mounted) return;
    if (result != null) {
      setState(() => _feedbacks.add(result));
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Feedback disimpan: ${result.name}')),
      );
    }
  }

  Future<void> _openList() async {
    if (_feedbacks.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Belum ada feedback. Isi formulir terlebih dahulu.'),
        ),
      );
      return;
    }

    final List<FeedbackItem>? updated =
        await Navigator.push<List<FeedbackItem>>(
          context,
          MaterialPageRoute(
            builder: (_) =>
                FeedbackListPage(initialList: List.from(_feedbacks)),
          ),
        );

    if (!mounted) return;
    if (updated != null) {
      setState(() {
        _feedbacks
          ..clear()
          ..addAll(updated);
      });
    }
  }

  void _openAbout() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const AboutPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      // 🔹 AppBar dengan gradien & ikon Flutter
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(70),
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF4FACFE), Color(0xFF00F2FE)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 8,
                offset: Offset(0, 3),
              ),
            ],
          ),
          child: SafeArea(
            child: Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/images/flutter_logo.png',
                    width: 36,
                    height: 36,
                  ),
                  const SizedBox(width: 10),
                  const Text(
                    'Flutter Campus Feedback',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                      shadows: [
                        Shadow(
                          color: Colors.black45,
                          blurRadius: 4,
                          offset: Offset(1, 1),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 24),

            // 🔹 Header deskripsi aplikasi
            Row(
              children: [
                Image.asset(
                  'assets/images/flutter_logo.png',
                  width: 64,
                  height: 64,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Kuesioner Kepuasan Mahasiswa terhadap Fasilitas dan Layanan Kampus',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: Colors.grey[800],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),

            // 🔹 Tombol menu keren
            _buildMenuCard(
              title: 'Formulir Feedback Mahasiswa',
              icon: Icons.feedback_outlined,
              gradient: const LinearGradient(
                colors: [Color(0xFF4FACFE), Color(0xFF00F2FE)],
              ),
              onTap: _openForm,
            ),
            const SizedBox(height: 16),

            _buildMenuCard(
              title: 'Daftar Feedback (${_feedbacks.length})',
              icon: Icons.list_alt_outlined,
              gradient: const LinearGradient(
                colors: [Color(0xFFFF9966), Color(0xFFFF5E62)],
              ),
              onTap: _openList,
            ),
            const SizedBox(height: 16),

            _buildMenuCard(
              title: 'Profil Aplikasi / Tentang Kami',
              icon: Icons.info_outline,
              gradient: const LinearGradient(
                colors: [Color(0xFF56CCF2), Color(0xFF2F80ED)],
              ),
              onTap: _openAbout,
            ),

            const Spacer(),
            const Text(
              '“Coding adalah seni memecahkan masalah dengan logika dan kreativitas.”',
              textAlign: TextAlign.center,
              style: TextStyle(fontStyle: FontStyle.italic),
            ),
          ],
        ),
      ),
    );
  }

  // 🔹 Widget reusable untuk tombol bergaya card
  Widget _buildMenuCard({
    required String title,
    required IconData icon,
    required Gradient gradient,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Ink(
        decoration: BoxDecoration(
          gradient: gradient,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.15),
              blurRadius: 10,
              offset: const Offset(0, 6),
            ),
          ],
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.5),
            width: 1.5,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 24),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: Colors.white, size: 26),
              const SizedBox(width: 12),
              Flexible(
                child: Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

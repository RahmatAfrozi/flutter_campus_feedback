import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'model/feedback_item.dart';

class FeedbackFormPage extends StatefulWidget {
  const FeedbackFormPage({super.key});

  @override
  State<FeedbackFormPage> createState() => _FeedbackFormPageState();
}

class _FeedbackFormPageState extends State<FeedbackFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _nimCtrl = TextEditingController();
  String? _faculty;
  final List<String> _facilities = [];
  int _satisfaction = 3;
  String _feedbackType = 'Apresiasi';
  String _message = '';
  bool _agreed = false;

  final List<String> _facultyOptions = [
    'Fakultas Sains dan Teknologi',
    'Fakultas Ushuluddin dan Studi Agama',
    'Fakultas Ekonomi dan Bisnis',
    'Fakultas Tarbiyah dan Keguruan',
    'Fakultas Adab dan Humaniora',
    'Fakultas Syariah',
    'Fakultas Dakwah',
  ];

  final List<String> _facilityOptions = [
    'Perpustakaan',
    'Laboratorium',
    'Ruang Kelas',
    'WiFi Kampus',
    'Kantin',
  ];

  @override
  void dispose() {
    _nameCtrl.dispose();
    _nimCtrl.dispose();
    super.dispose();
  }

  void _toggleFacility(String facility, bool selected) {
    setState(() {
      selected ? _facilities.add(facility) : _facilities.remove(facility);
    });
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    if (_faculty == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Silakan pilih fakultas')));
      return;
    }

    if (_facilities.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Pilih minimal 1 fasilitas')),
      );
      return;
    }

    final item = FeedbackItem(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: _nameCtrl.text.trim(),
      nim: _nimCtrl.text.trim(),
      faculty: _faculty!,
      facilities: List.from(_facilities),
      satisfaction: _satisfaction,
      feedbackType: _feedbackType,
      message: _message.trim(),
      agreed: _agreed,
    );

    Navigator.pop(context, item);
  }

  InputDecoration get _inputBorder => InputDecoration(
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
    enabledBorder: OutlineInputBorder(
      borderSide: BorderSide(color: Colors.grey.shade400, width: 1),
      borderRadius: BorderRadius.circular(8),
    ),
    focusedBorder: const OutlineInputBorder(
      borderSide: BorderSide(color: Colors.blue, width: 2),
    ),
    errorBorder: const OutlineInputBorder(
      borderSide: BorderSide(color: Colors.red, width: 2),
    ),
    focusedErrorBorder: const OutlineInputBorder(
      borderSide: BorderSide(color: Colors.redAccent, width: 2),
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Form Feedback Mahasiswa')),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              // === Nama ===
              TextFormField(
                controller: _nameCtrl,
                decoration: _inputBorder.copyWith(
                  labelText: 'Nama Mahasiswa',
                  hintText: 'Masukkan nama lengkap',
                ),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Nama wajib diisi' : null,
              ),
              const SizedBox(height: 12),

              // === NIM ===
              TextFormField(
                controller: _nimCtrl,
                decoration: _inputBorder.copyWith(
                  labelText: 'NIM',
                  hintText: '9 angka',
                ),
                keyboardType: TextInputType.number,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(9),
                ],
                validator: (v) {
                  if (v == null || v.trim().isEmpty) {
                    return 'NIM wajib diisi';
                  }
                  if (v.trim().length != 9) {
                    return 'NIM harus terdiri dari 9 angka';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),

              // === Fakultas ===
              DropdownButtonFormField<String>(
                decoration: _inputBorder.copyWith(labelText: 'Fakultas'),
                items: _facultyOptions
                    .map((f) => DropdownMenuItem(value: f, child: Text(f)))
                    .toList(),
                onChanged: (v) => setState(() => _faculty = v),
                validator: (v) => (v == null ? 'Pilih fakultas' : null),
              ),
              const SizedBox(height: 12),

              // === Fasilitas ===
              const Text(
                'Fasilitas yang Dinilai:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              ..._facilityOptions.map(
                (f) => CheckboxListTile(
                  title: Text(f),
                  value: _facilities.contains(f),
                  onChanged: (val) => _toggleFacility(f, val ?? false),
                ),
              ),
              const SizedBox(height: 12),

              // === Slider Kepuasan ===
              Text('Nilai Kepuasan: $_satisfaction'),
              Slider(
                value: _satisfaction.toDouble(),
                min: 1,
                max: 5,
                divisions: 4,
                label: '$_satisfaction',
                onChanged: (v) => setState(() => _satisfaction = v.round()),
              ),
              const SizedBox(height: 12),

              // === Jenis Feedback ===
              const Text(
                'Jenis Feedback:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              RadioMenuButton<String>(
                value: 'Apresiasi',
                groupValue: _feedbackType,
                onChanged: (v) => setState(() => _feedbackType = v!),
                child: const Text('Apresiasi'),
              ),
              RadioMenuButton<String>(
                value: 'Saran',
                groupValue: _feedbackType,
                onChanged: (v) => setState(() => _feedbackType = v!),
                child: const Text('Saran'),
              ),
              RadioMenuButton<String>(
                value: 'Keluhan',
                groupValue: _feedbackType,
                onChanged: (v) => setState(() => _feedbackType = v!),
                child: const Text('Keluhan'),
              ),
              const SizedBox(height: 12),

              // === Pesan ===
              TextFormField(
                maxLines: 3,
                decoration: _inputBorder.copyWith(
                  labelText: 'Saran / Keluhan / Apresiasi',
                ),
                onChanged: (v) => _message = v,
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? 'Kolom ini wajib diisi'
                    : null,
              ),
              const SizedBox(height: 12),

              // === Persetujuan ===
              SwitchListTile(
                title: const Text('Setuju Syarat & Ketentuan'),
                value: _agreed,
                onChanged: (v) => setState(() => _agreed = v),
              ),
              const SizedBox(height: 16),

              // === Tombol Simpan Feedback (dengan border & gradient) ===
              Container(
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF4FACFE), Color(0xFF00F2FE)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.blue.withValues(alpha: 0.3),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.5),
                    width: 1.2,
                  ),
                ),
                child: ElevatedButton(
                  onPressed: _save,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    minimumSize: const Size.fromHeight(50),
                  ),
                  child: const Text(
                    'Simpan Feedback',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

class Pertemuan6 extends StatefulWidget {
  const Pertemuan6({super.key});

  @override
  State<Pertemuan6> createState() => _Pertemuan6State();
}

class _Pertemuan6State extends State<Pertemuan6> {
  final _namaController = TextEditingController();
  final _nimController = TextEditingController();
  final _kelasController = TextEditingController();

  final List<String> _hobiList = [
    'Membaca',
    'Olahraga',
    'Musik',
    'Game',
    'Traveling',
  ];

  final Map<String, bool> _selectedHobi = {
    'Membaca': false,
    'Olahraga': false,
    'Musik': false,
    'Game': false,
    'Traveling': false,
  };

  bool _agreeTerms = false;

  @override
  void dispose() {
    _namaController.dispose();
    _nimController.dispose();
    _kelasController.dispose();
    super.dispose();
  }

  // ================= SUBMIT =================
  void _submit() {
    final nama = _namaController.text.trim();
    final nim = _nimController.text.trim();
    final kelas = _kelasController.text.trim();

    final hobiDipilih = _selectedHobi.entries
        .where((e) => e.value)
        .map((e) => e.key)
        .toList();

    if (nama.isEmpty || nim.isEmpty || kelas.isEmpty) {
      _showSnack('Harap isi semua data diri!');
      return;
    }

    if (hobiDipilih.isEmpty) {
      _showSnack('Pilih minimal 1 hobi!');
      return;
    }

    if (!_agreeTerms) {
      _showSnack('Harap setujui syarat dan ketentuan!');
      return;
    }

    _showOverlaySuccess();

    Future.delayed(const Duration(milliseconds: 500), () {
      if (!mounted) return;

      showDialog(
        context: context,
        builder: (_) => _SuccessDialog(
          nama: nama,
          nim: nim,
          kelas: kelas,
          hobi: hobiDipilih,
        ),
      );
    });
  }

  // ================= SNACK =================
  void _showSnack(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  // ================= OVERLAY =================
  void _showOverlaySuccess() {
    final overlay = Overlay.of(context, rootOverlay: true);

    final entry = OverlayEntry(
      builder: (context) => Positioned(
        top: 70,
        right: 16,
        child: Material(
          color: Colors.transparent,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: const Color(0xFF7BC74D),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Text(
              'Pendaftaran Berhasil Disimpan!!',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );

    overlay.insert(entry);

    Future.delayed(const Duration(milliseconds: 500), () {
      entry.remove();
    });
  }

  // ================= UI =================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF7BC74D),
        leading: const BackButton(color: Colors.white),
        title: const Text(
          'Form dengan Checkbox',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildDataDiriCard(),
            const SizedBox(height: 16),
            _buildHobiCard(),
            const SizedBox(height: 16),
            _buildTermsCheckbox(),
            const SizedBox(height: 20),
            _buildSubmitButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildDataDiriCard() {
    return _card(
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _title('Data Diri'),
          const SizedBox(height: 12),
          _input(_namaController, 'Nama Lengkap', Icons.person_outline),
          _input(_nimController, 'NIM', Icons.tag,
              keyboardType: TextInputType.number),
          _input(_kelasController, 'Kelas', Icons.book_outlined),
        ],
      ),
    );
  }

  Widget _buildHobiCard() {
    return _card(
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _title('Hobi'),
          const SizedBox(height: 12),
          Column(
            children: _hobiList.map((hobi) {
              return Row(
                children: [
                  Checkbox(
                    value: _selectedHobi[hobi],
                    onChanged: (val) {
                      setState(() {
                        _selectedHobi[hobi] = val ?? false;
                      });
                    },
                  ),
                  Text(hobi),
                ],
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildTermsCheckbox() {
    return CheckboxListTile(
      value: _agreeTerms,
      onChanged: (val) {
        setState(() {
          _agreeTerms = val ?? false;
        });
      },
      title: const Text('Saya menyetujui syarat dan ketentuan'),
    );
  }

  Widget _buildSubmitButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: _submit,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF3B7BF5),
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 16),
        ),
        child: const Text('DAFTAR SEKARANG'),
      ),
    );
  }

  // ================= REUSABLE =================
  Widget _card(Widget child) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF4F4F8),
        borderRadius: BorderRadius.circular(16),
      ),
      child: child,
    );
  }

  Widget _title(String text) {
    return Text(
      text,
      style: const TextStyle(fontWeight: FontWeight.bold),
    );
  }

  Widget _input(TextEditingController c, String label, IconData icon,
      {TextInputType keyboardType = TextInputType.text}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: TextField(
        controller: c,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          prefixIcon: Icon(icon),
          labelText: label,
        ),
      ),
    );
  }
}

// ================= DIALOG =================
class _SuccessDialog extends StatelessWidget {
  final String nama, nim, kelas;
  final List<String> hobi;

  const _SuccessDialog({
    required this.nama,
    required this.nim,
    required this.kelas,
    required this.hobi,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Berhasil'),
      content: Text(
        'Nama: $nama\nNIM: $nim\nKelas: $kelas\nHobi: ${hobi.join(', ')}',
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('OK'),
        ),
      ],
    );
  }
}
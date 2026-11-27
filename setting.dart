import 'package:flutter/material.dart';
import 'package:p8_naufalprak/theme.dart';
import 'package:provider/provider.dart';

class HalamanSetting extends StatefulWidget {
  const HalamanSetting({super.key});

  @override
  State<HalamanSetting> createState() => _HalamanSettingState();
}

class _HalamanSettingState extends State<HalamanSetting> {
  final TextEditingController _namaController = TextEditingController();

  // State lokal untuk preferensi tambahan
  bool _suaraAktif = true;
  bool _getarAktif = true;
  bool _penghematBaterai = false;

  @override
  void dispose() {
    _namaController.dispose();
    super.dispose();
  }

  void _simpanNama() {
    final nama = _namaController.text.trim();
    if (nama.isEmpty) return;

    context.read<ThemeProvider>().saveNama(nama);
    _namaController.clear();
    FocusScope.of(context).unfocus();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Nama berhasil disimpan')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ThemeProvider>();
    final nama = provider.namaUser;
    final isDark = provider.isDarkMode;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pengaturan'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Icon(
              isDark ? Icons.dark_mode : Icons.light_mode,
              color: isDark ? Colors.amber : Colors.orange,
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Kartu Input & Sapaan Nama
          Card(
            color: theme.colorScheme.surfaceContainerHigh,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: theme.colorScheme.primaryContainer,
                        foregroundColor: theme.colorScheme.onPrimaryContainer,
                        child: Icon(isDark ? Icons.dark_mode : Icons.person),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          nama.isEmpty ? 'Halo, Pengunjung' : 'Halo, $nama',
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _namaController,
                    onSubmitted: (_) => _simpanNama(),
                    decoration: const InputDecoration(
                      labelText: 'Nama Pengguna',
                      hintText: 'Masukkan nama...',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  FilledButton.icon(
                    onPressed: _simpanNama,
                    icon: const Icon(Icons.check),
                    label: const Text('Submit'),
                  ),
                ],
              ),
            ),
          ),
          
          const SizedBox(height: 12),
          
          // Kartu Switch Mode Gelap
          Card(
            color: theme.colorScheme.surfaceContainerHigh,
            child: SwitchListTile(
              secondary: Icon(
                isDark ? Icons.dark_mode : Icons.light_mode,
                color: isDark ? Colors.amber : Colors.orange,
              ),
              title: const Text('Mode Gelap'),
              subtitle: Text(isDark ? 'Aktif (Mode Malam)' : 'Nonaktif (Mode Terang)'),
              value: isDark,
              onChanged: (val) => context.read<ThemeProvider>().toggleTheme(val),
            ),
          ),

          const SizedBox(height: 12),

          // Kartu Pengaturan Tambahan (Suara, Getar, Baterai)
          Card(
            color: theme.colorScheme.surfaceContainerHigh,
            child: Column(
              children: [
                SwitchListTile(
                  secondary: const Icon(Icons.volume_up),
                  title: const Text('Suara'),
                  subtitle: Text(_suaraAktif ? 'Aktif' : 'MUTE'),
                  value: _suaraAktif,
                  onChanged: (val) {
                    setState(() {
                      _suaraAktif = val;
                    });
                  },
                ),
                const Divider(height: 1),
                SwitchListTile(
                  secondary: const Icon(Icons.vibration),
                  title: const Text('Getar'),
                  subtitle: Text(_getarAktif ? 'Aktif' : 'Nonaktif'),
                  value: _getarAktif,
                  onChanged: (val) {
                    setState(() {
                      _getarAktif = val;
                    });
                  },
                ),
                const Divider(height: 1),
                SwitchListTile(
                  secondary: const Icon(Icons.battery_saver),
                  title: const Text('Penghemat Baterai'),
                  subtitle: Text(_penghematBaterai ? 'Aktif' : 'Nonaktif'),
                  value: _penghematBaterai,
                  onChanged: (val) {
                    setState(() {
                      _penghematBaterai = val;
                    });
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
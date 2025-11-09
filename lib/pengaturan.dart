import 'package:flutter/material.dart';
import 'app_colors.dart';

class PengaturanPage extends StatefulWidget {
  const PengaturanPage({super.key});

  @override
  State<PengaturanPage> createState() => _PengaturanPageState();
}

class _PengaturanPageState extends State<PengaturanPage> {
  bool _darkMode = false;
  bool _notifications = true;
  String _language = 'Bahasa Indonesia';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text('Pengaturan', style: TextStyle(color: AppColors.text)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.accent),
          onPressed: () => Navigator.pushReplacementNamed(context, '/home'),
        ),
      ),
      body: ListView(
        children: [
          const SizedBox(height: 16),
          
          // Tampilan Section
          _buildSection(
            title: 'Tampilan',
            children: [
              SwitchListTile(
                title: const Text('Mode Gelap', style: TextStyle(color: AppColors.text)),
                subtitle: const Text('Menggunakan tema gelap untuk aplikasi', style: TextStyle(color: AppColors.textMuted)),
                value: _darkMode,
                activeThumbColor: AppColors.primary,
                tileColor: AppColors.panel,
                onChanged: (value) {
                  setState(() => _darkMode = value);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Mode Gelap akan tersedia segera')),
                  );
                },
              ),
              ListTile(
                title: const Text('Bahasa', style: TextStyle(color: AppColors.text)),
                subtitle: Text(_language, style: const TextStyle(color: AppColors.textMuted)),
                trailing: const Icon(Icons.chevron_right, color: AppColors.text),
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      backgroundColor: AppColors.panel,
                      title: const Text('Pilih Bahasa', style: TextStyle(color: AppColors.text)),
                      content: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          ListTile(
                            title: const Text('Bahasa Indonesia', style: TextStyle(color: AppColors.text)),
                            onTap: () {
                              setState(() => _language = 'Bahasa Indonesia');
                              Navigator.pop(context);
                            },
                            selected: _language == 'Bahasa Indonesia',
                            selectedTileColor: AppColors.background,
                          ),
                          ListTile(
                            title: const Text('English', style: TextStyle(color: AppColors.text)),
                            onTap: () {
                              setState(() => _language = 'English');
                              Navigator.pop(context);
                            },
                            selected: _language == 'English',
                            selectedTileColor: AppColors.background,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ],
          ),

          // Notifikasi Section
          _buildSection(
            title: 'Notifikasi',
            children: [
              SwitchListTile(
                title: const Text('Notifikasi', style: TextStyle(color: AppColors.text)),
                subtitle: const Text('Terima pemberitahuan dari aplikasi', style: TextStyle(color: AppColors.textMuted)),
                value: _notifications,
                activeThumbColor: AppColors.primary,
                tileColor: AppColors.panel,
                onChanged: (value) => setState(() => _notifications = value),
              ),
              ListTile(
                title: const Text('Jenis Notifikasi', style: TextStyle(color: AppColors.text)),
                subtitle: const Text('Atur jenis notifikasi yang diterima', style: TextStyle(color: AppColors.textMuted)),
                trailing: const Icon(Icons.chevron_right, color: AppColors.text),
                enabled: _notifications,
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Pengaturan notifikasi akan tersedia segera')),
                  );
                },
              ),
            ],
          ),

          // Privasi & Keamanan Section
          _buildSection(
            title: 'Privasi & Keamanan',
            children: [
              ListTile(
                title: const Text('Ubah Password', style: TextStyle(color: AppColors.text)),
                leading: const Icon(Icons.lock_outline, color: AppColors.accent),
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Ubah password akan tersedia segera')),
                  );
                },
              ),
              ListTile(
                title: const Text('Data & Privasi', style: TextStyle(color: AppColors.text)),
                leading: const Icon(Icons.security, color: AppColors.accent),
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Pengaturan privasi akan tersedia segera')),
                  );
                },
              ),
            ],
          ),

          // Tentang Section
          _buildSection(
            title: 'Tentang',
            children: [
              ListTile(
                title: const Text('Versi Aplikasi', style: TextStyle(color: AppColors.text)),
                subtitle: const Text('1.0.0', style: TextStyle(color: AppColors.textMuted)),
                leading: const Icon(Icons.info_outline, color: AppColors.accent),
              ),
              ListTile(
                title: const Text('Syarat & Ketentuan', style: TextStyle(color: AppColors.text)),
                leading: const Icon(Icons.description_outlined, color: AppColors.accent),
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Syarat & Ketentuan akan tersedia segera')),
                  );
                },
              ),
              ListTile(
                title: const Text('Kebijakan Privasi', style: TextStyle(color: AppColors.text)),
                leading: const Icon(Icons.privacy_tip_outlined, color: AppColors.accent),
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Kebijakan Privasi akan tersedia segera')),
                  );
                },
              ),
            ],
          ),

          const SizedBox(height: 32),
          // Logout button
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              icon: const Icon(Icons.logout, color: AppColors.background),
              label: const Text('Keluar', style: TextStyle(color: AppColors.background)),
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    backgroundColor: AppColors.panel,
                    title: const Text('Konfirmasi', style: TextStyle(color: AppColors.text)),
                    content: const Text('Apakah Anda yakin ingin keluar?', style: TextStyle(color: AppColors.textMuted)),
                    actions: [
                      TextButton(
                        child: const Text('Batal', style: TextStyle(color: AppColors.text)),
                        onPressed: () => Navigator.pop(context),
                      ),
                      TextButton(
                        child: const Text('Ya, Keluar', style: TextStyle(color: AppColors.primary)),
                        onPressed: () {
                          Navigator.pop(context); // Close dialog
                          Navigator.pushReplacementNamed(context, '/login'); // Go to login
                        },
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }

  Widget _buildSection({required String title, required List<Widget> children}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Text(
              title,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: AppColors.textMuted,
              ),
            ),
          ),
          Container(
            margin: const EdgeInsets.only(bottom: 16),
            decoration: BoxDecoration(
              color: AppColors.panel,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(children: children),
          ),
      ],
    );
  }
}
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
        backgroundColor: Colors.white,
        elevation: 1,
        title: const Text('Pengaturan', style: TextStyle(color: Colors.black87)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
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
                title: const Text('Mode Gelap'),
                subtitle: const Text('Menggunakan tema gelap untuk aplikasi'),
                value: _darkMode,
                onChanged: (value) {
                  setState(() => _darkMode = value);
                  // TODO: Implement dark mode
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Mode Gelap akan tersedia segera')),
                  );
                },
              ),
              ListTile(
                title: const Text('Bahasa'),
                subtitle: Text(_language),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text('Pilih Bahasa'),
                      content: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          RadioListTile(
                            title: const Text('Bahasa Indonesia'),
                            value: 'Bahasa Indonesia',
                            groupValue: _language,
                            onChanged: (value) {
                              setState(() => _language = value.toString());
                              Navigator.pop(context);
                            },
                          ),
                          RadioListTile(
                            title: const Text('English'),
                            value: 'English',
                            groupValue: _language,
                            onChanged: (value) {
                              setState(() => _language = value.toString());
                              Navigator.pop(context);
                            },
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
                title: const Text('Notifikasi'),
                subtitle: const Text('Terima pemberitahuan dari aplikasi'),
                value: _notifications,
                onChanged: (value) => setState(() => _notifications = value),
              ),
              ListTile(
                title: const Text('Jenis Notifikasi'),
                subtitle: const Text('Atur jenis notifikasi yang diterima'),
                trailing: const Icon(Icons.chevron_right),
                enabled: _notifications,
                onTap: () {
                  // TODO: Implement notification types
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
                title: const Text('Ubah Password'),
                leading: const Icon(Icons.lock_outline),
                onTap: () {
                  // TODO: Implement change password
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Ubah password akan tersedia segera')),
                  );
                },
              ),
              ListTile(
                title: const Text('Data & Privasi'),
                leading: const Icon(Icons.security),
                onTap: () {
                  // TODO: Implement privacy settings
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
                title: const Text('Versi Aplikasi'),
                subtitle: const Text('1.0.0'),
                leading: const Icon(Icons.info_outline),
              ),
              ListTile(
                title: const Text('Syarat & Ketentuan'),
                leading: const Icon(Icons.description_outlined),
                onTap: () {
                  // TODO: Show terms and conditions
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Syarat & Ketentuan akan tersedia segera')),
                  );
                },
              ),
              ListTile(
                title: const Text('Kebijakan Privasi'),
                leading: const Icon(Icons.privacy_tip_outlined),
                onTap: () {
                  // TODO: Show privacy policy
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
                backgroundColor: Colors.red,
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
              icon: const Icon(Icons.logout),
              label: const Text('Keluar'),
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text('Konfirmasi'),
                    content: const Text('Apakah Anda yakin ingin keluar?'),
                    actions: [
                      TextButton(
                        child: const Text('Batal'),
                        onPressed: () => Navigator.pop(context),
                      ),
                      TextButton(
                        child: const Text('Ya, Keluar', style: TextStyle(color: Colors.red)),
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
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Colors.grey[600],
            ),
          ),
        ),
        Container(
          margin: const EdgeInsets.only(bottom: 16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(children: children),
        ),
      ],
    );
  }
}
import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'user.dart';

class ProfilPage extends StatefulWidget {
  const ProfilPage({super.key});

  @override
  State<ProfilPage> createState() => _ProfilPageState();
}

class _ProfilPageState extends State<ProfilPage> {
  @override
  void dispose() {
    super.dispose();
  }

  

  

  

  

  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => Navigator.maybePop(context),
        ),
        title: const Text('Profil', style: TextStyle(color: Colors.black87)),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Avatar / photo (dummy)
              CircleAvatar(
                radius: 56,
                backgroundColor: AppColors.primary,
                child: ClipOval(
                  child: SizedBox(
                    width: 100,
                    height: 100,
                    child: Image.network(
                      'https://via.placeholder.com/150.png?text=Avatar',
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => const Icon(Icons.person, size: 56, color: Colors.white),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Name, NIM/ID, Email (from currentUser)
              ValueListenableBuilder<String>(
                valueListenable: currentUser.name,
                builder: (context, name, _) => Text(name, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              ),
              const SizedBox(height: 6),
              Text('NIM: 1234567890', style: const TextStyle(color: Colors.black54)),
              const SizedBox(height: 6),
              ValueListenableBuilder<String>(
                valueListenable: currentUser.email,
                builder: (context, email, _) => Text(email, style: const TextStyle(color: Colors.black54)),
              ),
              const SizedBox(height: 18),

              // Small row for additional info (Prodi - Semester)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 6)],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: const [
                    Column(
                      children: [
                        Text('Prodi', style: TextStyle(color: Colors.black54)),
                        SizedBox(height: 6),
                        Text('Teknik Informatika', style: TextStyle(fontWeight: FontWeight.w600)),
                      ],
                    ),
                    VerticalDivider(width: 24, thickness: 1, color: Colors.grey),
                    Column(
                      children: [
                        Text('Semester', style: TextStyle(color: Colors.black54)),
                        SizedBox(height: 6),
                        Text('6', style: TextStyle(fontWeight: FontWeight.w600)),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Back to Dashboard button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
                  onPressed: () {
                    // Navigate explicitly to HomePage to ensure we return to the dashboard
                    Navigator.pushReplacementNamed(context, '/home');
                  },
                  icon: const Icon(Icons.arrow_back),
                  label: const Text('Kembali ke Dashboard'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

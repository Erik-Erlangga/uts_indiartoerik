import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'shared_background.dart';
import 'user.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  

  void _onNavTap(int index) {
    // Jika menekan tab Akun (index 2), buka halaman profil
    if (index == 2) {
      Navigator.pushNamed(context, '/profile');
      return;
    }
    setState(() => _selectedIndex = index);
  }

  

  @override
  Widget build(BuildContext context) {
    return AppBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: AppColors.white,
          elevation: 0,
          // App title — show the logged-in user's name
          title: ValueListenableBuilder<String>(
            valueListenable: currentUser.name,
            builder: (context, name, _) {
              final display = (name.isNotEmpty)
                  ? (name.length == 1 ? name.toUpperCase() : '${name[0].toUpperCase()}${name.substring(1)}')
                  : 'Aplikasi Saya';
              return Text(display, style: const TextStyle(color: Colors.black));
            },
          ),
          centerTitle: false,
          leading: const Padding(
            padding: EdgeInsets.only(left: 12.0),
            child: CircleAvatar(
              backgroundColor: AppColors.primary,
              child: Icon(Icons.person, color: Colors.white),
            ),
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.notifications_none, color: Colors.black54),
              onPressed: () {},
            ),
            PopupMenuButton<int>(
              icon: const Icon(Icons.more_vert, color: Colors.black54),
              itemBuilder: (context) => [
                const PopupMenuItem(value: 1, child: Text('Profil')),
                const PopupMenuItem(value: 2, child: Text('Pengaturan')),
              ],
              onSelected: (v) {
                if (v == 1) {
                  Navigator.pushNamed(context, '/profile');
                  return;
                }
                if (v == 2) {
                  Navigator.pushNamed(context, '/pengaturan');
                  return;
                }
              },
            ),
          ],
        ),
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.only(top: 12, bottom: 80),
            children: [
              // Banner (improved): responsive AspectRatio, image with gradient overlay and heading
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: AspectRatio(
                    aspectRatio: 16 / 6,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        // Local asset image (gunung.jpg)
                        Image.asset(
                          'assets/images/gunung.jpg',
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            // If gunung.jpg isn't found, fall back to a bundled fallback image
                            return Image.asset(
                              'assets/images/bg_login.jpg',
                              fit: BoxFit.cover,
                            );
                          },
                        ),

                        // Gradient overlay for better text contrast
                        Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [Colors.black.withOpacity(0.25), Colors.transparent],
                            ),
                          ),
                        ),

                        // Banner text
                        Positioned(
                          left: 16,
                          bottom: 16,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: const [
                              Text('Selamat Datang', style: TextStyle(color: Colors.white70, fontSize: 14)),
                              SizedBox(height: 4),
                              Text('Jelajahi fitur terbaru', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),

              // Header greeting (uses currentUser)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: ValueListenableBuilder<String>(
                  valueListenable: currentUser.name,
                  builder: (context, name, _) {
                    // Capitalize first letter for a nicer greeting
                    final display = (name.isNotEmpty)
                        ? (name.length == 1 ? name.toUpperCase() : '${name[0].toUpperCase()}${name.substring(1)}')
                        : 'Pengguna';
                    return Text(
                      'Halo, $display',
                      style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.text),
                    );
                  },
                ),
              ),
              const SizedBox(height: 12),

              // Primary menu (row of 3 items)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  children: [
                    // Profil
                    Expanded(
                      child: GestureDetector(
                        onTap: () => Navigator.pushNamed(context, '/profile'),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 20),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 6)],
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: const [
                              Icon(Icons.person, size: 28, color: Colors.black87),
                              SizedBox(height: 8),
                              Text('Profil', style: TextStyle(fontWeight: FontWeight.w600)),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),

                    // Data
                    Expanded(
                      child: GestureDetector(
                        onTap: () => Navigator.pushNamed(context, '/data'),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 20),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 6)],
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: const [
                              Icon(Icons.list, size: 28, color: Colors.black87),
                              SizedBox(height: 8),
                              Text('Data', style: TextStyle(fontWeight: FontWeight.w600)),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),

                    // Pengaturan
                    Expanded(
                      child: GestureDetector(
                        onTap: () => Navigator.pushNamed(context, '/pengaturan'),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 20),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 6)],
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: const [
                              Icon(Icons.settings, size: 28, color: Colors.black87),
                              SizedBox(height: 8),
                              Text('Pengaturan', style: TextStyle(fontWeight: FontWeight.w600)),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),

              // Tips & Berita (kept)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8)],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text('Tips & Berita', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      SizedBox(height: 8),
                      Text('Lihat pembaruan terbaru, tips penggunaan, dan pengumuman penting di sini.'),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton(
          backgroundColor: AppColors.primary,
          child: const Icon(Icons.add),
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Tindakan cepat')));
          },
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: _onNavTap,
          selectedItemColor: AppColors.primary,
          unselectedItemColor: Colors.black54,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Beranda'),
            BottomNavigationBarItem(icon: Icon(Icons.calendar_today), label: 'Jadwal'),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Akun'),
          ],
        ),
      ),
    );
  }
}

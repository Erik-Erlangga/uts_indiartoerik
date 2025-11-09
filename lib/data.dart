import 'package:flutter/material.dart';
import 'app_colors.dart';

class DataPage extends StatefulWidget {
  const DataPage({super.key});

  @override
  State<DataPage> createState() => _DataPageState();
}

class _DataPageState extends State<DataPage> {
  final _searchController = TextEditingController();
  String _selectedFilter = 'Semua';
  
  // Dummy data untuk demonstrasi
  final List<Map<String, dynamic>> _items = [
    {
      'title': 'Laporan Semester 1',
      'date': '2025-10-01',
      'type': 'Akademik',
      'status': 'Selesai',
      'icon': Icons.school,
    },
    {
      'title': 'Tugas Akhir',
      'date': '2025-11-05',
      'type': 'Proyek',
      'status': 'Dalam Proses',
      'icon': Icons.assignment,
    },
    {
      'title': 'Praktikum Mobile',
      'date': '2025-11-10',
      'type': 'Praktikum',
      'status': 'Akan Datang',
      'icon': Icons.phone_android,
    },
    {
      'title': 'Rapat Kelompok',
      'date': '2025-11-07',
      'type': 'Kegiatan',
      'status': 'Akan Datang',
      'icon': Icons.groups,
    },
  ];

  List<Map<String, dynamic>> get filteredItems {
    if (_selectedFilter == 'Semua') return _items;
    return _items.where((item) => item['type'] == _selectedFilter).toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text('Data Saya', style: TextStyle(color: AppColors.text)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.accent),
          onPressed: () => Navigator.pushReplacementNamed(context, '/home'),
        ),
      ),
      body: Column(
        children: [
          // Search bar dengan filter chips
          Container(
            padding: const EdgeInsets.all(16),
            color: AppColors.panel,
            child: Column(
              children: [
                // Search bar
                TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: 'Cari data...',
                    prefixIcon: const Icon(Icons.search, color: AppColors.textMuted),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    filled: true,
                    fillColor: AppColors.panel,
                    hintStyle: const TextStyle(color: AppColors.textMuted),
                  ),
                  style: const TextStyle(color: AppColors.text),
                ),
                const SizedBox(height: 16),
                // Filter chips
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      FilterChip(
                        selected: _selectedFilter == 'Semua',
                        label: const Text('Semua', style: TextStyle(color: AppColors.text)),
                        selectedColor: AppColors.primary.withAlpha((0.14 * 255).round()),
                        backgroundColor: AppColors.panel,
                        onSelected: (selected) {
                          setState(() => _selectedFilter = 'Semua');
                        },
                      ),
                      const SizedBox(width: 8),
                      FilterChip(
                        selected: _selectedFilter == 'Akademik',
                        label: const Text('Akademik', style: TextStyle(color: AppColors.text)),
                        selectedColor: AppColors.primary.withAlpha((0.14 * 255).round()),
                        backgroundColor: AppColors.panel,
                        onSelected: (selected) {
                          setState(() => _selectedFilter = 'Akademik');
                        },
                      ),
                      const SizedBox(width: 8),
                      FilterChip(
                        selected: _selectedFilter == 'Proyek',
                        label: const Text('Proyek', style: TextStyle(color: AppColors.text)),
                        selectedColor: AppColors.primary.withAlpha((0.14 * 255).round()),
                        backgroundColor: AppColors.panel,
                        onSelected: (selected) {
                          setState(() => _selectedFilter = 'Proyek');
                        },
                      ),
                      const SizedBox(width: 8),
                      FilterChip(
                        selected: _selectedFilter == 'Praktikum',
                        label: const Text('Praktikum', style: TextStyle(color: AppColors.text)),
                        selectedColor: AppColors.primary.withAlpha((0.14 * 255).round()),
                        backgroundColor: AppColors.panel,
                        onSelected: (selected) {
                          setState(() => _selectedFilter = 'Praktikum');
                        },
                      ),
                      const SizedBox(width: 8),
                      FilterChip(
                        selected: _selectedFilter == 'Kegiatan',
                        label: const Text('Kegiatan', style: TextStyle(color: AppColors.text)),
                        selectedColor: AppColors.primary.withAlpha((0.14 * 255).round()),
                        backgroundColor: AppColors.panel,
                        onSelected: (selected) {
                          setState(() => _selectedFilter = 'Kegiatan');
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // List data dengan cards
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: filteredItems.length,
              itemBuilder: (context, index) {
                final item = filteredItems[index];
                return Card(
                  color: AppColors.panel,
                  margin: const EdgeInsets.only(bottom: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(16),
                    leading: CircleAvatar(
                      backgroundColor: AppColors.accent.withAlpha((0.12 * 255).round()),
                      child: Icon(item['icon'], color: AppColors.accent),
                    ),
                    title: Text(
                      item['title'],
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: AppColors.text,
                      ),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 8),
                        Text('Tipe: ${item['type']}', style: const TextStyle(color: AppColors.textMuted)),
                        const SizedBox(height: 4),
                        Text('Tanggal: ${item['date']}', style: const TextStyle(color: AppColors.textMuted)),
                        const SizedBox(height: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: _getStatusColor(item['status']).withAlpha((0.12 * 255).round()),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            item['status'],
                            style: TextStyle(
                              color: _getStatusColor(item['status']),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.more_vert, color: AppColors.text),
                      onPressed: () {
                        // Show bottom sheet with actions
                        showModalBottomSheet(
                          context: context,
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.vertical(
                              top: Radius.circular(20),
                            ),
                          ),
                          builder: (context) => Container(
                            padding: const EdgeInsets.symmetric(vertical: 20),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                ListTile(
                                  leading: const Icon(Icons.edit),
                                  title: const Text('Edit'),
                                  onTap: () {
                                    Navigator.pop(context);
                                    // TODO: Implement edit
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(content: Text('Edit item')),
                                    );
                                  },
                                ),
                                ListTile(
                                  leading: const Icon(Icons.delete_outline),
                                  title: const Text('Hapus'),
                                  onTap: () {
                                    Navigator.pop(context);
                                    // TODO: Implement delete
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(content: Text('Hapus item')),
                                    );
                                  },
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.add),
        onPressed: () {
          // TODO: Implement add new data
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Tambah data baru')),
          );
        },
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'Selesai':
        return Colors.green;
      case 'Dalam Proses':
        return Colors.orange;
      case 'Akan Datang':
        return Colors.blue;
      default:
        return Colors.grey;
    }
  }
}
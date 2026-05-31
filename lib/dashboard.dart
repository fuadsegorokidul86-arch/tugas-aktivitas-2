import 'package:flutter/material.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 0;

  final List<Map<String, String>> pets = [
    {
      'name': 'Luna',
      'type': 'Kucing',
      'breed': 'British Shorthair',
      'age': '3 Bulan',
      'description': 'Luna adalah anak kucing yang sangat tenang dan suka bermain-main. Dia sudah terbiasa dengan lingkungan sekitar.',
      'image': 'https://images.unsplash.com/photo-1546182990-dffeafbe841d?auto=format&fit=crop&w=800&q=60',
    },
    {
      'name': 'Bimo',
      'type': 'Anjing',
      'breed': 'Labrador',
      'age': '8 Bulan',
      'description': 'Bimo adalah anak anjing yang ramah, aktif, dan sangat suka berlari di taman.',
      'image': 'https://images.unsplash.com/photo-1518791841217-8f162f1e1131?auto=format&fit=crop&w=800&q=60',
    },
    {
      'name': 'Milo',
      'type': 'Kelinci',
      'breed': 'Holland Lop',
      'age': '5 Bulan',
      'description': 'Milo adalah kelinci yang lembut dan suka digendong. Ia sangat cocok untuk keluarga dengan anak-anak.',
      'image': 'https://images.unsplash.com/photo-1516455207990-7a41ce80f7ee?auto=format&fit=crop&w=800&q=60',
    },
    {
      'name': 'Kiko',
      'type': 'Burung',
      'breed': 'Lovebird',
      'age': '2 Bulan',
      'description': 'Kiko adalah burung lovebird yang ceria dan mudah dijinakkan. Cocok untuk pemula.',
      'image': 'https://loremflickr.com/800/600/bird',
    },
  ];

  void _onNavTap(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _openCategory(String category) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => PetCategoryPage(category: category, pets: pets)),
    );
  }

  void _openAdoption(Map<String, String> pet) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => AdoptionPage(pet: pet)),
    );
  }

  Widget _categoryButton(IconData icon, String label) {
    return OutlinedButton.icon(
      onPressed: () => _openCategory(label),
      icon: Icon(icon, color: Colors.orange[700]),
      label: Text(label, style: const TextStyle(color: Colors.black)),
      style: OutlinedButton.styleFrom(
        backgroundColor: Colors.grey[50],
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  Widget _buildHomeTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 1,
                child: Padding(
                  padding: const EdgeInsets.only(top: 24.0, left: 8.0),
                  child: Text(
                    'Project 1',
                    style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: Colors.grey[900]),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                flex: 2,
                child: Column(
                  children: [
                    Material(
                      elevation: 2,
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        height: 140,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: Colors.grey[100],
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.all(12.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: const [
                                    Text('PetAdopt', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                                    SizedBox(height: 8),
                                    Text('Find your new friend', style: TextStyle(color: Colors.grey)),
                                  ],
                                ),
                              ),
                            ),
                            ClipRRect(
                              borderRadius: const BorderRadius.horizontal(right: Radius.circular(12)),
                              child: Image.network(
                                'https://images.unsplash.com/photo-1507149833265-60c372daea22?auto=format&fit=crop&w=400&q=60',
                                width: 140,
                                height: 140,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    Material(
                      elevation: 1,
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        height: 260,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(borderRadius: BorderRadius.circular(12), color: Colors.white),
                        child: GridView.count(
                          physics: const NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          crossAxisCount: 2,
                          mainAxisSpacing: 8,
                          crossAxisSpacing: 8,
                          childAspectRatio: 3,
                          children: [
                            _categoryButton(Icons.pets, 'Kucing'),
                            _categoryButton(Icons.pets, 'Anjing'),
                            _categoryButton(Icons.pets, 'Kelinci'),
                            _categoryButton(Icons.pets, 'Burung'),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _buildHewanTab() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: pets.length,
      itemBuilder: (context, index) {
        final pet = pets[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          elevation: 2,
          child: ListTile(
            contentPadding: const EdgeInsets.all(12),
              leading: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                pet['image']!,
                width: 72,
                height: 72,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  width: 72,
                  height: 72,
                  color: Colors.grey[200],
                  child: const Icon(Icons.broken_image, color: Colors.grey),
                ),
              ),
            ),
            title: Text(pet['name']!, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text('${pet['type']} • ${pet['age']}', style: const TextStyle(color: Colors.grey)),
            trailing: ElevatedButton(
              onPressed: () => _openAdoption(pet),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green[600]),
              child: const Text('Ajukan', style: TextStyle(fontSize: 12)),
            ),
          ),
        );
      },
    );
  }

  Widget _buildProfileTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 24),
          const Text('Profile', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
          const SizedBox(height: 24),
          Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            elevation: 3,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text('Fuad Ubaidillah Muzaki', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  SizedBox(height: 8),
                  Text('1462300056', style: TextStyle(fontSize: 18, color: Colors.grey)),
                  SizedBox(height: 16),
                  Text('Praktikum PAB 2026', style: TextStyle(fontSize: 16)),
                  SizedBox(height: 8),
                  Text('Aplikasi adopsi hewan dengan navigasi bar dan tampilan sederhana.', style: TextStyle(fontSize: 14, color: Colors.black87)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Project 1'),
        backgroundColor: Colors.green[600],
      ),
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          _buildHomeTab(),
          _buildHewanTab(),
          _buildProfileTab(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onNavTap,
        selectedItemColor: Colors.green[700],
        unselectedItemColor: Colors.grey[600],
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.pets), label: 'Hewan'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

class PetCategoryPage extends StatelessWidget {
  final String category;
  final List<Map<String, String>> pets;

  const PetCategoryPage({super.key, required this.category, required this.pets});

  @override
  Widget build(BuildContext context) {
    final filtered = pets.where((pet) => pet['type'] == category).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text('Jenis Hewan: $category'),
        backgroundColor: Colors.green[600],
      ),
      body: filtered.isEmpty
          ? Center(
              child: Text('Tidak ada hewan untuk kategori $category', style: TextStyle(color: Colors.grey[700], fontSize: 16)),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: filtered.length,
              itemBuilder: (context, index) {
                final pet = filtered[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  elevation: 3,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.network(
                            pet['image']!,
                            width: 120,
                            height: 120,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) => Container(
                              width: 120,
                              height: 120,
                              color: Colors.grey[200],
                              child: const Icon(Icons.broken_image, color: Colors.grey),
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(pet['name']!, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                              const SizedBox(height: 4),
                              Text('${pet['breed']} • ${pet['age']}', style: const TextStyle(color: Colors.grey)),
                              const SizedBox(height: 12),
                              Text(pet['description']!, style: const TextStyle(fontSize: 13, color: Colors.black87)),
                              const SizedBox(height: 12),
                              SizedBox(
                                width: double.infinity,
                                child: ElevatedButton(
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(builder: (_) => AdoptionPage(pet: pet)),
                                    );
                                  },
                                  style: ElevatedButton.styleFrom(backgroundColor: Colors.green[600]),
                                  child: const Text('AJUKAN ADOPSI'),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}

class AdoptionPage extends StatelessWidget {
  final Map<String, String> pet;

  const AdoptionPage({super.key, required this.pet});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Adopsi'),
        backgroundColor: Colors.green[600],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.network(
                pet['image']!,
                height: 260,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  height: 260,
                  color: Colors.grey[200],
                  child: const Icon(Icons.broken_image, size: 48, color: Colors.grey),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(pet['name']!, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            Text('${pet['breed']} • ${pet['age']}', style: const TextStyle(color: Colors.grey, fontSize: 16)),
            const SizedBox(height: 16),
            const Text('Tentang', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(pet['description']!, style: const TextStyle(fontSize: 15, color: Colors.black87)),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                showDialog<void>(
                  context: context,
                  builder: (dialogContext) => AlertDialog(
                    title: const Text('Ajukan Adopsi'),
                    content: Text('Kamu akan mengajukan adopsi untuk ${pet['name']}.'),
                    actions: [
                      TextButton(onPressed: () => Navigator.pop(dialogContext), child: const Text('Batal')),
                      TextButton(
                        onPressed: () {
                          Navigator.pop(dialogContext);
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Permohonan adopsi ${pet['name']} terkirim')));
                        },
                        child: const Text('Ok'),
                      ),
                    ],
                  ),
                );
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.blue[900], padding: const EdgeInsets.symmetric(vertical: 16)),
              child: const Text('AJUKAN ADOPSI', style: TextStyle(fontSize: 16)),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: () {
                showDialog<void>(
                  context: context,
                  builder: (dialogContext) => AlertDialog(
                    title: const Text('Jadwalkan Kunjungan'),
                    content: Text('Apakah kamu ingin menjadwalkan kunjungan ke shelter untuk ${pet['name']}?'),
                    actions: [
                      TextButton(onPressed: () => Navigator.pop(dialogContext), child: const Text('Batal')),
                      TextButton(
                        onPressed: () {
                          Navigator.pop(dialogContext);
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Kunjungan untuk ${pet['name']} berhasil dijadwalkan')));
                        },
                        child: const Text('Ok'),
                      ),
                    ],
                  ),
                );
              },
              icon: const Icon(Icons.calendar_today),
              label: const Text('JADWALKAN KUNJUNGAN'),
            ),
          ],
        ),
      ),
    );
  }
}

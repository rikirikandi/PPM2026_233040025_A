import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.grey[300],
      ),
      home: const ProfilePage(),
    );
  }
}


class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {

  String nama = 'Riki Rikandi';

  String tentangSaya =
      'Saya suka belajar hal baru, terutama yang berkaitan dengan teknologi dan pengembangan aplikasi mobile.';

  String pendidikan =
      'Universitas Pasundan - Semester 6\nIPK: 3.60';


  String kontak =
      'rikirikandi1242@gmail.com\n+62 896-3760-3791';

  XFile? selectedImage;

  XFile? gambarPengalaman;

  String judulPengalaman = 'Belum ada pengalaman';

  String deskripsiPengalaman =
      'Tambahkan pengalaman melalui menu Upload Pengalaman';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil Saya'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search), // diganti dari more_vert ke search
            onPressed: () {},
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(color: Colors.blue),
              child: const Text(
                'Menu',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
            const ListTile(leading: Icon(Icons.home), title: Text('Beranda')),
            const ListTile(leading: Icon(Icons.person), title: Text('Profil')),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('Pengaturan'),
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) {
                    return AlertDialog(
                      title: const Text('Pengaturan'),
                      content: const Text('Halaman pengaturan belum tersedia.'),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.of(context).pop(); // tutup dialog
                          },
                          child: const Text('OK'),
                        ),
                      ],
                    );
                  },
                );
              },
            ),

            const ListTile(leading: Icon(Icons.info), title: Text('Tentang')),
            ListTile(
              leading: const Icon(Icons.widgets),
              title: const Text('Widget Gallery'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const GalleryHome()),
                );
              },
            ),

            ListTile(
              leading: const Icon(Icons.upload_file),
              title: const Text('Upload Pengalaman'),
              onTap: () async {
                Navigator.pop(context);

                final result = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const EditPengalamanPage(),
                  ),
                );

                if (result != null) {
                  setState(() {
                    gambarPengalaman = result['gambar'];
                    judulPengalaman = result['judul'];
                    deskripsiPengalaman = result['deskripsi'];
                  });
                }
              },
            ),

          ],
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center, // diganti dari stretch ke center
          children: [
            // === HEADER PROFIL ===
            Center(
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundImage:
                    selectedImage != null
                        ? NetworkImage(selectedImage!.path)
                        : const AssetImage('assets/foto_pp.jpeg')
                    as ImageProvider,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    nama,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Mahasiswa Teknik Informatika',
                    style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),

            Row(
              children: [
                Expanded(child: _StatBox(label: 'Post', value: '99')),
                Expanded(child: _StatBox(label: 'Teman', value: '999')),
                Expanded(child: _StatBox(label: 'Like', value: '9999')),
              ],
            ),
            const SizedBox(height: 24),

            // === SECTION CARD ===
            _SectionCard(
              icon: Icons.info_outline,
              title: 'Tentang Saya',
              contentWidget: Text(tentangSaya),
            ),

            _SectionCard(
              icon: Icons.school,
              title: 'Pendidikan',
              contentWidget: Text(pendidikan),
            ),

            _SectionCard(
              icon: Icons.favorite,
              title: 'Hobi & Minat',
              contentWidget: const Text(
                'Coding • Game • Menonton • Musik',
              ),
            ),

            _SectionCard(
              icon: Icons.email,
              title: 'Kontak',
              contentWidget: Text(kontak),
            ),

            _SectionCard(
              icon: Icons.star,
              title: 'Skills',
              contentWidget: Wrap(
                spacing: 8,
                children: const [
                  Chip(label: Text('All Role')),
                  Chip(label: Text('Menembak')),
                  Chip(label: Text('UI/UX')),
                  Chip(label: Text('Cyber Security')),
                  Chip(label: Text('Full-Stack Developer')),
                ],
              ),
            ),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [

                        const Row(
                          children: [
                            Icon(Icons.work, color: Colors.blue),
                            SizedBox(width: 8),
                            Text(
                              'Pengalaman',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),

                        PopupMenuButton<String>(
                          onSelected: (value) async {

                            if (value == 'edit') {

                              final result = await Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => EditPengalamanPage(
                                    judulAwal: judulPengalaman,
                                    deskripsiAwal: deskripsiPengalaman,
                                    gambarAwal: gambarPengalaman,
                                  ),
                                ),
                              );

                              if (result != null) {
                                setState(() {
                                  gambarPengalaman = result['gambar'];
                                  judulPengalaman = result['judul'];
                                  deskripsiPengalaman =
                                  result['deskripsi'];
                                });
                              }
                            }

                            if (value == 'hapus') {
                              setState(() {
                                gambarPengalaman = null;
                                judulPengalaman =
                                'Belum ada pengalaman';
                                deskripsiPengalaman =
                                'Tambahkan pengalaman melalui menu Upload Pengalaman';
                              });
                            }
                          },

                          itemBuilder: (context) => [

                            const PopupMenuItem(
                              value: 'edit',
                              child: Row(
                                children: [
                                  Icon(Icons.edit),
                                  SizedBox(width: 8),
                                  Text('Edit'),
                                ],
                              ),
                            ),

                            const PopupMenuItem(
                              value: 'hapus',
                              child: Row(
                                children: [
                                  Icon(Icons.delete),
                                  SizedBox(width: 8),
                                  Text('Hapus'),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),

                    const SizedBox(height: 12),

                    ListTile(
                      leading: gambarPengalaman != null
                          ? ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(
                          gambarPengalaman!.path,
                          width: 60,
                          height: 60,
                          fit: BoxFit.cover,
                        ),
                      )
                          : const Icon(
                        Icons.image,
                        size: 50,
                      ),

                      title: Text(judulPengalaman),

                      subtitle: Text(deskripsiPengalaman),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 80),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {

          final result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => EditProfilePage(
                nama: nama,
                tentang: tentangSaya,
                pendidikan: pendidikan,
                kontak: kontak,
                gambar: selectedImage,
              ),
            ),
          );

          if (result != null) {
            setState(() {
              nama = result['nama'];
              tentangSaya = result['tentang'];
              pendidikan = result['pendidikan'];
              kontak = result['kontak'];
              selectedImage = result['gambar'];
            });
          }
        },
        icon: const Icon(Icons.edit),
        label: const Text('Edit Profil'),
      ),

      bottomNavigationBar: NavigationBar(
        selectedIndex: 0,
        onDestinationSelected: (index) {
        },
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.person), label: 'Profil'),
          NavigationDestination(icon: Icon(Icons.message), label: 'Pesan'),
          NavigationDestination(icon: Icon(Icons.settings), label: 'Setting'),
        ],
      ),

    );
  }
}

class _StatBox extends StatelessWidget {
  final String label;
  final String value;
  const _StatBox({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(color: Colors.grey.shade600),
        ),
      ],
    );
  }
}

class _SectionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final Widget contentWidget;
  const _SectionCard({
    required this.icon,
    required this.title,
    required this.contentWidget,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: Colors.blue),
                const SizedBox(width: 8),
                Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold))
              ],
            ),
            const SizedBox(height: 12),
            contentWidget,
          ],
        ),
      ),
    );
  }
}
class GalleryHome extends StatelessWidget {
  const GalleryHome({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = [
      ('Display', Icons.image, Colors.blue),
      ('Input', Icons.edit, Colors.green),
      ('Button', Icons.smart_button, Colors.orange),
      ('Feedback', Icons.notifications, Colors.purple),
      ('Layout', Icons.dashboard, Colors.teal),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Widget Gallery')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: categories.length,
        separatorBuilder: (_, __) => const SizedBox(height: 8),
        itemBuilder: (context, i) {
          final (name, icon, color) = categories[i];
          return Card(
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: color,
                child: Icon(icon, color: Colors.white),
              ),
              title: Text(name),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => CategoryPage(name: name),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
class CategoryPage extends StatelessWidget {
  final String name;
  const CategoryPage({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    final body = switch (name) {
      'Display' => _DisplayDemo(),
      'Input' =>  _InputDemo(),
      'Button' => _ButtonDemo(),
      'Feedback' => _FeedbackDemo(),
      'Layout' => _LayoutDemo(),
      _ => const Center(child: Text('?')),
    };

    return Scaffold(
      appBar: AppBar(title: Text(name)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: body,
      ),
    );
  }
}
class _FeedbackDemo extends StatelessWidget {
  const _FeedbackDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ElevatedButton(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Halo dari SnackBar!')),
            );
          },
          child: const Text('Tampilkan SnackBar'),
        ),
        const SizedBox(height: 8),
        ElevatedButton(
          onPressed: () {
            showDialog(
              context: context,
              builder: (_) => AlertDialog(
                title: const Text('Konfirmasi'),
                content: const Text('Yakin ingin lanjut?'),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Batal'),
                  ),
                  ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Ya'),
                  ),
                ],
              ),
            );
          },
          child: const Text('Tampilkan Dialog'),
        ),
        const SizedBox(height: 16),
        const Text('Progress Indicator:'),
        const SizedBox(height: 8),
        const LinearProgressIndicator(value: 0.6),
        const SizedBox(height: 12),
        const Center(child: CircularProgressIndicator()),
      ],
    );
  }
}
class _LayoutDemo extends StatelessWidget {
  const _LayoutDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Stack = widget bertumpuk'),
        const SizedBox(height: 8),
        SizedBox(
          height: 120,
          child: Stack(
            children: [
              Container(width: double.infinity, color: Colors.blue.shade100),
              Positioned(
                top: 12,
                left: 12,
                child: Container(width: 50, height: 50, color: Colors.red),
              ),
              const Positioned(
                bottom: 12,
                right: 12,
                child: Icon(Icons.star, size: 40, color: Colors.amber),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        const Text('Wrap = auto-pindah baris saat penuh'),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: List.generate(
            8,
                (i) => Container(
              padding: const EdgeInsets.all(12),
              color: Colors.teal.shade100,
              child: Text('Item ${i + 1}'),
            ),
          ),
        ),
        const SizedBox(height: 16),
        const Text('GridView (count: 3)'),
        const SizedBox(height: 8),
        SizedBox(
          height: 200,
          child: GridView.count(
            crossAxisCount: 3,
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
            children: List.generate(
              6,
                  (i) => Container(
                color: Colors.purple.shade100,
                alignment: Alignment.center,
                child: Text('${i + 1}'),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
class _DisplayDemo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: const [
        Text('Contoh Display Widgets'),
        SizedBox(height: 12),
        Text('Ini adalah Text widget'),
        Icon(Icons.star, color: Colors.amber, size: 40),
      ],
    );
  }
}

class _InputDemo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: const [
        TextField(decoration: InputDecoration(labelText: 'Masukkan teks')),
        SizedBox(height: 12),
        TextField(decoration: InputDecoration(labelText: 'Password'), obscureText: true),
      ],
    );
  }
}

class _ButtonDemo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ElevatedButton(onPressed: () {}, child: const Text('ElevatedButton')),
        TextButton(onPressed: () {}, child: const Text('TextButton')),
        OutlinedButton(onPressed: () {}, child: const Text('OutlinedButton')),
      ],
    );
  }
}

class EditProfilePage extends StatefulWidget {
  final String nama;
  final String tentang;
  final String pendidikan;
  final String kontak;
  final XFile? gambar;

  const EditProfilePage({
    super.key,
    required this.nama,
    required this.tentang,
    required this.pendidikan,
    required this.kontak,
    required this.gambar,
  });

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  late TextEditingController namaController;
  late TextEditingController tentangController;
  late TextEditingController pendidikanController;
  late TextEditingController kontakController;

  XFile? imageFile;
  final ImagePicker picker = ImagePicker();

  @override
  void initState() {
    super.initState();

    namaController =
        TextEditingController(text: widget.nama);

    tentangController =
        TextEditingController(text: widget.tentang);

    pendidikanController =
        TextEditingController(text: widget.pendidikan);

    kontakController =
        TextEditingController(text: widget.kontak);

    imageFile = widget.gambar;
  }

  Future<void> pickImage() async {
    final picked =
    await picker.pickImage(source: ImageSource.gallery);

    if (picked != null) {

      setState(() {
        imageFile = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Profile'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            children: [
              CircleAvatar(
                radius: 50,
                backgroundImage:
                imageFile != null ? NetworkImage(imageFile!.path) : null,
                child: imageFile == null
                    ? const Icon(Icons.person, size: 50)
                    : null,
              ),

              const SizedBox(height: 12),

              ElevatedButton(
                onPressed: pickImage,
                child: const Text('Pilih Foto'),
              ),

              const SizedBox(height: 24),
              TextField(
                controller: namaController,
                decoration: const InputDecoration(
                  labelText: 'Nama',
                ),
              ),

              const SizedBox(height: 16),

              TextField(
                controller: tentangController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Tentang Saya',
                ),
              ),

              const SizedBox(height: 16),

              TextField(
                controller: pendidikanController,
                decoration: const InputDecoration(
                  labelText: 'Pendidikan',
                ),
              ),


              const SizedBox(height: 16),

              TextField(
                controller: kontakController,
                decoration: const InputDecoration(
                  labelText: 'Kontak',
                ),
              ),

              const SizedBox(height: 24),

              ElevatedButton(
                onPressed: () {
                  Navigator.pop(
                    context,
                    {
                      'nama': namaController.text,
                      'tentang': tentangController.text,
                      'pendidikan': pendidikanController.text,
                      'kontak': kontakController.text,
                      'gambar': imageFile,
                    },
                  );
                },
                child: const Text('Simpan'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class EditPengalamanPage extends StatefulWidget {

  final String judulAwal;
  final String deskripsiAwal;
  final XFile? gambarAwal;

  const EditPengalamanPage({
    super.key,
    this.judulAwal = '',
    this.deskripsiAwal = '',
    this.gambarAwal,
  });

  @override
  State<EditPengalamanPage> createState() =>
      _EditPengalamanPageState();
}

class _EditPengalamanPageState
    extends State<EditPengalamanPage> {


  final judulController = TextEditingController();
  final deskripsiController = TextEditingController();

  XFile? imageFile;

  final ImagePicker picker = ImagePicker();

  @override
  void initState() {
    super.initState();

    judulController.text =
        widget.judulAwal;

    deskripsiController.text =
        widget.deskripsiAwal;

    imageFile = widget.gambarAwal;
  }

  Future<void> pickImage() async {
    final picked =
    await picker.pickImage(source: ImageSource.gallery);

    if (picked != null) {
      setState(() {
        imageFile = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Upload Pengalaman'),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [

            GestureDetector(
              onTap: pickImage,

              child: Container(
                height: 200,
                width: double.infinity,

                decoration: BoxDecoration(
                  border: Border.all(
                    color: Colors.deepPurple,
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),

                child: imageFile == null
                    ? const Column(
                  mainAxisAlignment:
                  MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.add_photo_alternate,
                      size: 60,
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Ketuk untuk pilih gambar',
                    ),
                  ],
                )
                    : ClipRRect(
                  borderRadius:
                  BorderRadius.circular(12),
                  child: Image.network(
                    imageFile!.path,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: judulController,
              decoration: const InputDecoration(
                labelText: 'Judul',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 16),

            TextField(
              controller: deskripsiController,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: 'Deskripsi',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(
                  context,
                  {
                    'gambar': imageFile,
                    'judul': judulController.text,
                    'deskripsi': deskripsiController.text,
                  },
                );
              },
              child: const Text(
                'Simpan Pengalaman',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'call_page.dart';
import 'message_page.dart';
import 'profile_page.dart';

void main() {
  runApp(const ContactApp());
}

class ContactApp extends StatefulWidget {
  const ContactApp({super.key});

  @override
  State<ContactApp> createState() => _ContactAppState();
}

class _ContactAppState extends State<ContactApp> {
  ThemeMode _themeMode = ThemeMode.light;

  void _toggleTheme() {
    setState(() {
      _themeMode =
          _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Daftar Kontak',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        brightness: Brightness.light,
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF5F7FA),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.indigo,
          foregroundColor: Colors.white,
          elevation: 4,
          centerTitle: true,
          systemOverlayStyle: SystemUiOverlayStyle.light,
        ),
        cardTheme: CardThemeData(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(color: Colors.indigo.withValues(alpha: 0.1), width: 1),
          ),
          elevation: 3,
          shadowColor: Colors.indigo.withValues(alpha: 0.2),
          margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
        ),
      ),
      darkTheme: ThemeData(
        colorSchemeSeed: Colors.indigoAccent,
        brightness: Brightness.dark,
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFF101014),
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.indigo[900],
          foregroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
          systemOverlayStyle: SystemUiOverlayStyle.light,
        ),
        cardTheme: CardThemeData(
          color: const Color(0xFF1E1E24),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(color: Colors.white.withValues(alpha: 0.1), width: 1),
          ),
          elevation: 4,
          margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
        ),
      ),
      themeMode: _themeMode,
      home: ContactGridPage(
        onToggleTheme: _toggleTheme,
        isDarkMode: _themeMode == ThemeMode.dark,
      ),
    );
  }
}

class Contact {
  final String name;
  final String phone;
  final String status;
  final String imageUrl; // Tambahkan properti imageUrl

  const Contact(this.name, this.phone, this.status, this.imageUrl); // Perbarui konstruktor
}

class ContactGridPage extends StatelessWidget {
  final VoidCallback onToggleTheme;
  final bool isDarkMode;

  const ContactGridPage({
    super.key,
    required this.onToggleTheme,
    required this.isDarkMode,
  });

  // Perbarui daftar kontak dengan imageUrl
  final List<Contact> contacts = const [
    Contact('Egha Rentenir', '0812-3456-7890', 'Online', 'assets/images/profile_male.png'),
    Contact('Arif Tetangga Sebelah', '0813-9876-5432', 'Offline', 'assets/images/profile_male.png'),
    Contact('Melani Kampus 1', '0821-9988-9988', 'Away', 'assets/images/profile_female.png'),
    Contact('Budi Kuliah', '0821-9988-7766', 'Away', 'assets/images/profile_male.png'),
    Contact('Ipul SMK', '0856-1234-5678', 'Online', 'assets/images/profile_male.png'),
    Contact('Vina Roblox', '0821-4466-7567', 'Online', 'assets/images/profile_female.png'),
    Contact('Rifqi Ketua Kartar', '0812-5566-7788', 'Offline', 'assets/images/profile_male.png'),
    Contact('Maman Bakso Langganan', '0877-6655-4433', 'Away', 'assets/images/profile_male.png'),
  ];

  Color _statusColor(String status) {
    switch (status.toLowerCase()) {
      case 'online':
        return Colors.greenAccent[400]!;
      case 'away':
        return Colors.amberAccent[400]!;
      default:
        return Colors.redAccent[200]!;
    }
  }

  void _showSnack(BuildContext context, String message) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 1),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        backgroundColor: Theme.of(context).colorScheme.inverseSurface,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Kontak Saya",
          style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1),
        ),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(25)),
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 10),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              shape: BoxShape.circle,
            ),
            child: IconButton(
              icon: Icon(isDarkMode ? Icons.light_mode : Icons.dark_mode),
              tooltip: 'Ganti Tema',
              onPressed: () {
                onToggleTheme();
                _showSnack(context,
                    isDarkMode ? "Mode Terang Diaktifkan" : "Mode Gelap Diaktifkan");
              },
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
        child: LayoutBuilder(
          builder: (context, constraints) {
            double aspectRatio;
            if (constraints.maxWidth < 500) {
              aspectRatio = 4.2;
            } else if (constraints.maxWidth < 900) {
              aspectRatio = 8;
            } else {
              aspectRatio = 14;
            }

            return GridView.builder(
              padding: const EdgeInsets.only(top: 10, bottom: 20),
              itemCount: contacts.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 1,
                childAspectRatio: aspectRatio,
                mainAxisSpacing: 8,
              ),
              itemBuilder: (context, index) {
                final contact = contacts[index];
                final statusColor = _statusColor(contact.status);

                return Card(
                  child: InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: () {
                      _showSnack(context, "Membuka profil ${contact.name}...");
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ProfilePage(contact: contact),
                        ),
                      );
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: ListTile(
                        leading: Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: theme.colorScheme.primary.withValues(alpha: 0.2),
                              width: 2,
                            ),
                          ),
                          // Ganti dengan CircleAvatar yang menggunakan backgroundImage
                          child: CircleAvatar(
                            radius: 28,
                            backgroundImage: AssetImage(contact.imageUrl), // Menggunakan gambar dari aset
                            backgroundColor: Colors.grey, // Fallback warna jika gambar gagal dimuat
                            child: contact.imageUrl.isEmpty // Tampilkan ikon jika imageUrl kosong
                                ? const Icon(Icons.person, size: 30, color: Colors.white)
                                : null,
                          ),
                        ),
                        title: Text(
                          contact.name,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        subtitle: Padding(
                          padding: const EdgeInsets.only(top: 4.0),
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 2),
                                decoration: BoxDecoration(
                                  color: statusColor.withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                      color: statusColor.withValues(alpha: 0.5)),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(Icons.circle,
                                        size: 8, color: statusColor),
                                    const SizedBox(width: 6),
                                    Text(
                                      contact.status,
                                      style: TextStyle(
                                        color: statusColor,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            _buildActionButton(
                              context,
                              icon: Icons.phone,
                              color: Colors.green,
                              onPressed: () =>
                                  _showCallDialog(context, contact),
                            ),
                            const SizedBox(width: 8),
                            _buildActionButton(
                              context,
                              icon: Icons.message,
                              color: Colors.blue,
                              onPressed: () {
                                _showSnack(context,
                                    "Membuka pesan untuk ${contact.name}");
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) =>
                                          MessagePage(contact: contact)),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }

  Widget _buildActionButton(BuildContext context,
      {required IconData icon,
      required Color color,
      required VoidCallback onPressed}) {
    return Container(
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: IconButton(
        icon: Icon(icon, color: color, size: 20),
        constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
        padding: EdgeInsets.zero,
        onPressed: onPressed,
      ),
    );
  }

  void _showCallDialog(BuildContext context, Contact contact) {
    showDialog(
      context: context,
      builder: (BuildContext ctx) {
        return AlertDialog(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Row(
            children: [
              const Icon(Icons.phone_in_talk, color: Colors.green),
              const SizedBox(width: 10),
              Text('Panggil ${contact.name}?'),
            ],
          ),
          content:
              const Text('Apakah anda yakin ingin memulai panggilan suara?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Batal', style: TextStyle(color: Colors.grey)),
            ),
            FilledButton.icon(
              style: FilledButton.styleFrom(
                backgroundColor: Colors.green,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
              ),
              icon: const Icon(Icons.call, size: 18),
              label: const Text('Panggil'),
              onPressed: () {
                Navigator.pop(ctx);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => CallPage(contact: contact),
                  ),
                );
              },
            ),
          ],
        );
      },
    );
  }
}
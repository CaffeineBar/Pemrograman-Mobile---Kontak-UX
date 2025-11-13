import 'package:flutter/material.dart';
import 'main.dart';

class ProfilePage extends StatelessWidget {
  final Contact contact;

  const ProfilePage({super.key, required this.contact});

  Color _statusColor(String status) {
    switch (status.toLowerCase()) {
      case 'online':
        return Colors.green;
      case 'away':
        return Colors.orange;
      default:
        return Colors.red;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = _statusColor(contact.status);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('Profil Kontak'),
        elevation: 0,
        backgroundColor: theme.colorScheme.primary, 
      ),
      body: Stack(
        alignment: Alignment.topCenter,
        children: [
          Container(
            height: 140,
            decoration: BoxDecoration(
              color: theme.colorScheme.primary,
              borderRadius: const BorderRadius.vertical(
                bottom: Radius.circular(40),
              ),
            ),
          ),
          
          SingleChildScrollView(
            padding: const EdgeInsets.only(top: 60), 
            child: Column(
              children: [
                Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: theme.scaffoldBackgroundColor, width: 5),
                    boxShadow: [
                       BoxShadow(
                        color: Colors.black.withValues(alpha: 0.1),
                        blurRadius: 10,
                        spreadRadius: 2,
                      )
                    ]
                  ),
                  // Ganti dengan CircleAvatar yang menggunakan backgroundImage
                  child: CircleAvatar(
                    radius: 65,
                    backgroundImage: AssetImage(contact.imageUrl), // Menggunakan gambar dari aset
                    backgroundColor: Colors.grey, // Fallback warna
                    child: contact.imageUrl.isEmpty
                        ? const Icon(Icons.person, size: 80, color: Colors.white)
                        : null,
                  ),
                ),
                
                const SizedBox(height: 20),
                
                Card(
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  elevation: 4,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  child: Padding(
                    padding: const EdgeInsets.all(25),
                    child: Column(
                      children: [
                        Text(
                          contact.name,
                          style: theme.textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: theme.colorScheme.onSurface,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: color.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            contact.status.toUpperCase(),
                            style: TextStyle(
                              color: color,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1.2,
                              fontSize: 12
                            ),
                          ),
                        ),
                        const Divider(height: 40),
                        ListTile(
                          leading: Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: Colors.blue.withValues(alpha: 0.1),
                              shape: BoxShape.circle
                            ),
                            child: const Icon(Icons.phone, color: Colors.blue),
                          ),
                          title: const Text("Nomor Telepon"),
                          subtitle: Text(
                            contact.phone,
                            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
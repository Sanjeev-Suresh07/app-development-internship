import 'package:flutter/material.dart';

// The app starts here.
void main() => runApp(const ProfileCardApp());

// Sets up the theme and the single screen of the app.
class ProfileCardApp extends StatelessWidget {
  const ProfileCardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Profile Card',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.teal, useMaterial3: true),
      home: const ProfileScreen(),
    );
  }
}

// The screen: an app bar and the card in the middle.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surfaceContainerHighest,
      appBar: AppBar(title: const Text('My Profile'), centerTitle: true),
      body: Center(
        // Lets the user scroll if the screen is very short.
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          // Stops the card from stretching too wide on big screens.
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 380),
            child: const ProfileCard(
              initials: 'SS',
              name: 'Sanjeev',
              role: 'App Development Intern',
              email: 'Sanjeev.s@example.com',
              phone: '+91 90000 00000',
              city: 'Chennai, India',
            ),
          ),
        ),
      ),
    );
  }
}

// The card with the avatar, name, role and contact rows.
class ProfileCard extends StatelessWidget {
  const ProfileCard({
    super.key,
    required this.initials,
    required this.name,
    required this.role,
    required this.email,
    required this.phone,
    required this.city,
  });

  final String initials;
  final String name;
  final String role;
  final String email;
  final String phone;
  final String city;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          // The column is only as tall as its children.
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              radius: 44,
              backgroundColor: colors.primary,
              child: Text(
                initials,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: colors.onPrimary,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              name,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            // A rounded label behind the role.
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: colors.primaryContainer,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                role,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: colors.onPrimaryContainer,
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Divider(),
            const SizedBox(height: 8),
            ContactRow(icon: Icons.email, text: email),
            ContactRow(icon: Icons.phone, text: phone),
            ContactRow(icon: Icons.location_on, text: city),
          ],
        ),
      ),
    );
  }
}

// One reusable line of contact information: an icon and some text.
class ContactRow extends StatelessWidget {
  const ContactRow({super.key, required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: colors.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, size: 20, color: colors.primary),
          const SizedBox(width: 12),
          // Expanded lets long text wrap instead of overflowing
          // on narrow screens.
          Expanded(child: Text(text)),
        ],
      ),
    );
  }
}

// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() => runApp(const TechAlphaCardApp());

class TechAlphaCardApp extends StatelessWidget {
  const TechAlphaCardApp({super.key});

  @override
  Widget build(BuildContext context) {
    const teal = Color(0xFF087F8C);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'TechAlpha Hub | Digital Card',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: teal, brightness: Brightness.light),
        fontFamily: 'Roboto',
      ),
      home: const BusinessCardPage(),
    );
  }
}

class BusinessCardPage extends StatelessWidget {
  const BusinessCardPage({super.key});

  static const email = 'info@techalphahub.online';
  static const website = 'https://techalphahub.online';
  static const facebook = 'facebook.com/techalphahub';
  static const instagram = '@techalphahub';

  void copy(BuildContext context, String value, String label) {
    Clipboard.setData(ClipboardData(text: value));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$label copied to clipboard')),
    );
  }

  @override
  Widget build(BuildContext context) {
    const teal = Color(0xFF087F8C);
    const navy = Color(0xFF102A43);

    return Scaffold(
      backgroundColor: const Color(0xFFF2F7F8),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(22),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Column(
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.fromLTRB(26, 34, 26, 30),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF087F8C), Color(0xFF07566A)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(28),
                      boxShadow: [
                        BoxShadow(
                          color: teal.withValues(alpha: .22),
                          blurRadius: 28,
                          offset: const Offset(0, 14),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Container(
                          width: 82,
                          height: 82,
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: .14),
                            borderRadius: BorderRadius.circular(24),
                            border: Border.all(color: Colors.white.withValues(alpha: .35)),
                          ),
                          child: const Icon(Icons.hub_rounded, color: Colors.white, size: 46),
                        ),
                        const SizedBox(height: 20),
                        const Text(
                          'TECHALPHA HUB',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 27,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.5,
                          ),
                        ),
                        const SizedBox(height: 7),
                        Text(
                          'Technology • Innovation • Digital Solutions',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.white.withValues(alpha: .86), fontSize: 12),
                        ),
                        const SizedBox(height: 30),
                        Container(height: 1, color: Colors.white.withValues(alpha: .25)),
                        const SizedBox(height: 24),
                        const Text(
                          'TREASURE IDEM',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 23,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Software Engineer  |  Founder',
                          style: TextStyle(color: Colors.white.withValues(alpha: .88), fontSize: 14),
                        ),
                        const SizedBox(height: 22),
                        const Wrap(
                          alignment: WrapAlignment.center,
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            _SkillChip('Web & Mobile Apps'),
                            _SkillChip('SEO & Digital Solutions'),
                            _SkillChip('Technology Training'),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(22),
                      border: Border.all(color: const Color(0xFFE2EAED)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('GET IN TOUCH', style: TextStyle(color: navy, fontWeight: FontWeight.w800, letterSpacing: 1.1)),
                        const SizedBox(height: 15),
                        _ContactRow(
                          icon: Icons.alternate_email_rounded,
                          title: 'Email',
                          value: email,
                          onTap: () => copy(context, email, 'Email'),
                        ),
                        const Divider(height: 22),
                        _ContactRow(
                          icon: Icons.language_rounded,
                          title: 'Website',
                          value: 'techalphahub.online',
                          onTap: () => copy(context, website, 'Website'),
                        ),
                        const Divider(height: 22),
                        _ContactRow(
                          icon: Icons.public_rounded,
                          title: 'Facebook',
                          value: facebook,
                          onTap: () => copy(context, 'https://www.$facebook', 'Facebook link'),
                        ),
                        const Divider(height: 22),
                        _ContactRow(
                          icon: Icons.camera_alt_outlined,
                          title: 'Instagram',
                          value: instagram,
                          onTap: () => copy(context, instagram, 'Instagram handle'),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  Text(
                    'Building practical technology for people and businesses.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.blueGrey.shade700, fontSize: 13, height: 1.5),
                  ),
                  const SizedBox(height: 10),
                  Text('TAP A CONTACT DETAIL TO COPY IT', style: TextStyle(color: Colors.blueGrey.shade400, fontSize: 10, letterSpacing: 1.1, fontWeight: FontWeight.w700)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SkillChip extends StatelessWidget {
  const _SkillChip(this.label);
  final String label;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: .13),
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: Colors.white.withValues(alpha: .22)),
        ),
        child: Text(label, style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w600)),
      );
}

class _ContactRow extends StatelessWidget {
  const _ContactRow({required this.icon, required this.title, required this.value, required this.onTap});
  final IconData icon;
  final String title;
  final String value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 3),
          child: Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(color: const Color(0xFFE8F4F5), borderRadius: BorderRadius.circular(13)),
                child: Icon(icon, color: const Color(0xFF087F8C), size: 20),
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: TextStyle(color: Colors.blueGrey.shade500, fontSize: 11)),
                    const SizedBox(height: 3),
                    Text(value, style: const TextStyle(color: Color(0xFF102A43), fontSize: 13, fontWeight: FontWeight.w600)),
                  ],
                ),
              ),
              const Icon(Icons.copy_rounded, size: 17, color: Color(0xFF8296A1)),
            ],
          ),
        ),
      );
}

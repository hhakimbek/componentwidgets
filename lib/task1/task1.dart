import 'package:flutter/material.dart';

class Task1 extends StatefulWidget {
  const Task1({super.key});

  @override
  State<Task1> createState() => _Task1State();
}

class _Task1State extends State<Task1> {
  void _showCardSnackBar({
    required Color accent,
    required Color background,
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();

    messenger.showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: Colors.transparent,
        elevation: 0,
        margin: const EdgeInsets.all(16),
        duration: const Duration(seconds: 4),
        content: _SnackCard(
          accent: accent,
          background: background,
          icon: icon,
          title: title,
          subtitle: subtitle,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFD9E1EF),
      appBar: AppBar(
        title: const Text('Task 1'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ElevatedButton(
              onPressed: () {
                _showCardSnackBar(
                  accent: const Color(0xFF16A34A),
                  background: const Color(0xFFE9FFF3),
                  icon: Icons.check_circle,
                  title: 'Your account is ready to be activated!',
                  subtitle:
                      'Congratulations, your account is approved and ready to be activated 👍',
                );
              },
              child: const Text('Success Snackbar'),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                _showCardSnackBar(
                  accent: const Color(0xFFEF4444),
                  background: const Color(0xFFFFE9E9),
                  icon: Icons.cancel,
                  title: 'Your bank account was rejected!',
                  subtitle:
                      "The bank couldn't approve your request even after the appeal.",
                );
              },
              child: const Text('Error Snackbar'),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                _showCardSnackBar(
                  accent: const Color(0xFFF59E0B),
                  background: const Color(0xFFFFF2DF),
                  icon: Icons.info,
                  title: 'Your bank account was not approved!',
                  subtitle:
                      "Your account was not approved, but don't worry send an appeal.",
                );
              },
              child: const Text('Warning Snackbar'),
            ),
          ],
        ),
      ),
    );
  }
}

class _SnackCard extends StatelessWidget {
  const _SnackCard({
    required this.accent,
    required this.background,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final Color accent;
  final Color background;
  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: accent.withOpacity(0.25)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 18,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: accent.withOpacity(0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: accent, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    height: 1.2,
                    color: Color(0xFF1F2937),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 12,
                    height: 1.3,
                    color: const Color(0xFF1F2937).withOpacity(0.7),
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

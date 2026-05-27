import 'package:flutter/material.dart';

class Task2 extends StatefulWidget {
  const Task2({super.key});

  @override
  State<Task2> createState() => _Task2State();
}

class _Task2State extends State<Task2> {
  void _showToast({
    required Color accent,
    required Color background,
    required IconData icon,
    required String text,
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
        content: _ToastCard(
          accent: accent,
          background: background,
          icon: icon,
          text: text,
          onClose: messenger.hideCurrentSnackBar,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F6FB),
      appBar: AppBar(
        title: const Text('Task 2'),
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
                _showToast(
                  accent: const Color(0xFF16A34A),
                  background: const Color(0xFFE9FFF3),
                  icon: Icons.check,
                  text: 'A successful toast.',
                );
              },
              child: const Text('Success Toast'),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                _showToast(
                  accent: const Color(0xFF2563EB),
                  background: const Color(0xFFEAF2FF),
                  icon: Icons.info_outline,
                  text: 'An informational toast.',
                );
              },
              child: const Text('Info Toast'),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                _showToast(
                  accent: const Color(0xFFF59E0B),
                  background: const Color(0xFFFFF2DF),
                  icon: Icons.warning_amber_rounded,
                  text: 'A warning toast.',
                );
              },
              child: const Text('Warning Toast'),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                _showToast(
                  accent: const Color(0xFFEF4444),
                  background: const Color(0xFFFFE9E9),
                  icon: Icons.error_outline,
                  text: 'A destructive toast.',
                );
              },
              child: const Text('Destructive Toast'),
            ),
          ],
        ),
      ),
    );
  }
}

class _ToastCard extends StatelessWidget {
  const _ToastCard({
    required this.accent,
    required this.background,
    required this.icon,
    required this.text,
    required this.onClose,
  });

  final Color accent;
  final Color background;
  final IconData icon;
  final String text;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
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
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: accent,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: Colors.white, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Color(0xFF1F2937),
              ),
            ),
          ),
          InkWell(
            onTap: onClose,
            borderRadius: BorderRadius.circular(999),
            child: const Padding(
              padding: EdgeInsets.all(6),
              child: Icon(Icons.close, size: 18, color: Color(0xFF374151)),
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';

class Task5 extends StatelessWidget {
  const Task5({super.key});

  static const _primaryBlue = Color(0xFF2563EB);
  static const _cardRadius = 18.0;

  Future<void> _showHiddenAppsDialog(BuildContext context) {
    return showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return _BaseDialog(
          title: 'Hidden apps',
          body: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                height: 150,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: const Color(0xFFF3F4F6),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Center(
                  child: Icon(Icons.phone_android,
                      size: 56, color: Color(0xFF6B7280)),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'You can recover the apps you hid from app page at any time here.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13,
                  height: 1.35,
                  color: const Color(0xFF111827).withOpacity(0.65),
                ),
              ),
            ],
          ),
          onCancel: () => Navigator.of(dialogContext).pop(),
          onConfirm: () => Navigator.of(dialogContext).pop(),
        );
      },
    );
  }

  Future<void> _showDeleteContentDialog(BuildContext context) {
    return showDialog<void>(
      context: context,
      builder: (dialogContext) {
        bool dontShow = true;
        return StatefulBuilder(
          builder: (context, setState) {
            return _BaseDialog(
              title: 'Delete content',
              body: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Are you sure to remove this content? You can access this file for 7 days in your trash.',
                    textAlign: TextAlign.left,
                    style: TextStyle(
                      fontSize: 13,
                      height: 1.35,
                      color: const Color(0xFF111827).withOpacity(0.65),
                    ),
                  ),
                  const SizedBox(height: 12),
                  InkWell(
                    onTap: () => setState(() => dontShow = !dontShow),
                    borderRadius: BorderRadius.circular(10),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 2, vertical: 6),
                      child: Row(
                        children: [
                          Checkbox(
                            value: dontShow,
                            onChanged: (v) =>
                                setState(() => dontShow = v ?? false),
                            activeColor: _primaryBlue,
                          ),
                          const SizedBox(width: 6),
                          const Expanded(
                            child: Text(
                              'Do not show it anymore',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF111827),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              onCancel: () => Navigator.of(dialogContext).pop(),
              onConfirm: () => Navigator.of(dialogContext).pop(),
            );
          },
        );
      },
    );
  }

  Future<void> _showPrivacyInfoDialog(BuildContext context) {
    return showDialog<void>(
      context: context,
      builder: (dialogContext) {
        String backupMode = 'Automatic';
        return StatefulBuilder(
          builder: (context, setState) {
            return _BaseDialog(
              title: 'Privacy info',
              body: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'The backups created with this functionality may contain some sensitive data.',
                    style: TextStyle(
                      fontSize: 13,
                      height: 1.35,
                      color: const Color(0xFF111827).withOpacity(0.65),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 10),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF3F4F6),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: const Color(0xFF111827).withOpacity(0.08),
                      ),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.tune, color: Color(0xFF6B7280)),
                        const SizedBox(width: 10),
                        Expanded(
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<String>(
                              value: backupMode,
                              isDense: true,
                              items: const [
                                DropdownMenuItem(
                                  value: 'Automatic',
                                  child: Text('Automatic'),
                                ),
                                DropdownMenuItem(
                                  value: 'Manual',
                                  child: Text('Manual'),
                                ),
                              ],
                              onChanged: (v) {
                                if (v == null) return;
                                setState(() => backupMode = v);
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              onCancel: () => Navigator.of(dialogContext).pop(),
              onConfirm: () => Navigator.of(dialogContext).pop(),
            );
          },
        );
      },
    );
  }

  Future<void> _showSearchBarDialog(BuildContext context) {
    return showDialog<void>(
      context: context,
      builder: (dialogContext) {
        String position = 'Top';
        return StatefulBuilder(
          builder: (context, setState) {
            return _BaseDialog(
              title: 'Search bar',
              body: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Select the search bar position. The page will continue to appear from the same side.',
                    style: TextStyle(
                      fontSize: 13,
                      height: 1.35,
                      color: const Color(0xFF111827).withOpacity(0.65),
                    ),
                  ),
                  const SizedBox(height: 10),
                  _RadioTile(
                    label: 'Top',
                    value: 'Top',
                    groupValue: position,
                    onChanged: (v) => setState(() => position = v),
                  ),
                  _RadioTile(
                    label: 'Bottom',
                    value: 'Bottom',
                    groupValue: position,
                    onChanged: (v) => setState(() => position = v),
                  ),
                ],
              ),
              onCancel: () => Navigator.of(dialogContext).pop(),
              onConfirm: () => Navigator.of(dialogContext).pop(),
            );
          },
        );
      },
    );
  }

  Future<void> _showUnlockMagicDialog(BuildContext context) {
    return showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return _BaseDialog(
          title: 'Unlock magic features',
          body: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                height: 150,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: const Color(0xFFF3F4F6),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Center(
                  child: Icon(Icons.auto_awesome,
                      size: 58, color: Color(0xFF2563EB)),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Discover the amazing features we designed to empower your customization experience',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13,
                  height: 1.35,
                  color: const Color(0xFF111827).withOpacity(0.65),
                ),
              ),
            ],
          ),
          onCancel: () => Navigator.of(dialogContext).pop(),
          onConfirm: () => Navigator.of(dialogContext).pop(),
        );
      },
    );
  }

  Future<void> _showAppAnimationDialog(BuildContext context) {
    return showDialog<void>(
      context: context,
      builder: (dialogContext) {
        String animation = 'Default';
        return StatefulBuilder(
          builder: (context, setState) {
            return _BaseDialog(
              title: 'App animation',
              body: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _RadioTile(
                    label: 'Default',
                    value: 'Default',
                    groupValue: animation,
                    onChanged: (v) => setState(() => animation = v),
                  ),
                  _RadioTile(
                    label: 'Fade in',
                    value: 'Fade in',
                    groupValue: animation,
                    onChanged: (v) => setState(() => animation = v),
                  ),
                  _RadioTile(
                    label: 'Slide from left',
                    value: 'Slide from left',
                    groupValue: animation,
                    onChanged: (v) => setState(() => animation = v),
                  ),
                ],
              ),
              onCancel: () => Navigator.of(dialogContext).pop(),
              onConfirm: () => Navigator.of(dialogContext).pop(),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F6FB),
      appBar: AppBar(
        title: const Text('Task 5'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _MenuButton(
              label: 'Hidden apps dialog',
              onTap: () => _showHiddenAppsDialog(context),
            ),
            _MenuButton(
              label: 'Delete content dialog',
              onTap: () => _showDeleteContentDialog(context),
            ),
            _MenuButton(
              label: 'Privacy info dialog',
              onTap: () => _showPrivacyInfoDialog(context),
            ),
            _MenuButton(
              label: 'Search bar dialog',
              onTap: () => _showSearchBarDialog(context),
            ),
            _MenuButton(
              label: 'Unlock magic dialog',
              onTap: () => _showUnlockMagicDialog(context),
            ),
            _MenuButton(
              label: 'App animation dialog',
              onTap: () => _showAppAnimationDialog(context),
            ),
          ],
        ),
      ),
    );
  }
}

class _MenuButton extends StatelessWidget {
  const _MenuButton({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: SizedBox(
        height: 44,
        child: ElevatedButton(
          onPressed: onTap,
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF111827),
            foregroundColor: Colors.white,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: Text(
            label,
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
        ),
      ),
    );
  }
}

class _BaseDialog extends StatelessWidget {
  const _BaseDialog({
    required this.title,
    required this.body,
    required this.onCancel,
    required this.onConfirm,
  });

  final String title;
  final Widget body;
  final VoidCallback onCancel;
  final VoidCallback onConfirm;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.white,
      elevation: 10,
      insetPadding: const EdgeInsets.symmetric(horizontal: 20),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(Task5._cardRadius),
      ),
      titlePadding: const EdgeInsets.fromLTRB(18, 18, 18, 10),
      contentPadding: const EdgeInsets.fromLTRB(18, 0, 18, 6),
      actionsPadding: const EdgeInsets.fromLTRB(18, 8, 18, 14),
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w800,
          color: Color(0xFF111827),
        ),
      ),
      content: body,
      actions: [
        Expanded(
          child: SizedBox(
            height: 40,
            child: ElevatedButton(
              onPressed: onCancel,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFF3F4F6),
                foregroundColor: const Color(0xFF6B7280),
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                textStyle: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
              child: const Text('Cancel'),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: SizedBox(
            height: 40,
            child: ElevatedButton(
              onPressed: onConfirm,
              style: ElevatedButton.styleFrom(
                backgroundColor: Task5._primaryBlue,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                textStyle: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
              child: const Text('Confirm'),
            ),
          ),
        ),
      ],
    );
  }
}

class _RadioTile extends StatelessWidget {
  const _RadioTile({
    required this.label,
    required this.value,
    required this.groupValue,
    required this.onChanged,
  });

  final String label;
  final String value;
  final String groupValue;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final selected = value == groupValue;
    return InkWell(
      onTap: () => onChanged(value),
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
        child: Row(
          children: [
            Radio<String>(
              value: value,
              groupValue: groupValue,
              onChanged: (v) {
                if (v == null) return;
                onChanged(v);
              },
              activeColor: Task5._primaryBlue,
            ),
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
                  color: const Color(0xFF111827),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

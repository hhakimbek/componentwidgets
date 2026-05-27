import 'package:flutter/material.dart';

class Task10 extends StatefulWidget {
  const Task10({super.key});

  @override
  State<Task10> createState() => _Task10State();
}

class _Task10State extends State<Task10> {
  final _members = const <_Member>[
    _Member('Robert Johnson', Color(0xFFF9A8D4)),
    _Member('Emily Davis', Color(0xFFD1D5DB)),
    _Member('Michael Thompson', Color(0xFF86EFAC)),
    _Member('Olivia Martinez', Color(0xFF93C5FD)),
    _Member('William Brown', Color(0xFFFDE047)),
  ];

  _Member? _selected;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F6FB),
      appBar: AppBar(
        title: const Text('Task 10'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 320),
          child: _DecoratedDropdown<_Member>(
            value: _selected,
            hintText: 'Select members',
            items: _members,
            itemLabel: (m) => m.name,
            itemBuilder: (m) => Row(
              children: [
                _Dot(color: m.color),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    m.name,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF111827),
                    ),
                  ),
                ),
              ],
            ),
            onChanged: (v) => setState(() => _selected = v),
          ),
        ),
      ),
    );
  }
}

class _DecoratedDropdown<T> extends StatelessWidget {
  const _DecoratedDropdown({
    required this.value,
    required this.hintText,
    required this.items,
    required this.itemLabel,
    required this.itemBuilder,
    required this.onChanged,
  });

  final T? value;
  final String hintText;
  final List<T> items;
  final String Function(T) itemLabel;
  final Widget Function(T) itemBuilder;
  final ValueChanged<T?> onChanged;

  @override
  Widget build(BuildContext context) {
    final baseBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide(
        color: const Color(0xFF111827).withOpacity(0.10),
      ),
    );

    final focusBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: const BorderSide(color: Color(0xFF2563EB), width: 1.5),
    );

    return DropdownButtonFormField<T>(
      value: value,
      isExpanded: true,
      decoration: InputDecoration(
        hintText: hintText,
        filled: true,
        fillColor: Colors.white,
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        enabledBorder: baseBorder,
        focusedBorder: focusBorder,
        border: baseBorder,
      ),
      icon: const Icon(Icons.keyboard_arrow_down_rounded),
      dropdownColor: Colors.white,
      borderRadius: BorderRadius.circular(12),
      menuMaxHeight: 260,
      selectedItemBuilder: (context) {
        return items.map((t) {
          return Text(
            itemLabel(t),
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Color(0xFF111827),
            ),
          );
        }).toList();
      },
      items: items
          .map(
            (t) => DropdownMenuItem<T>(
              value: t,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: itemBuilder(t),
              ),
            ),
          )
          .toList(),
      onChanged: onChanged,
    );
  }
}

class _Dot extends StatelessWidget {
  const _Dot({required this.color});
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 14,
      height: 14,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
    );
  }
}

class _Member {
  const _Member(this.name, this.color);
  final String name;
  final Color color;
}

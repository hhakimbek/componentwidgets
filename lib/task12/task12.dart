import 'package:flutter/material.dart';

class Task12 extends StatefulWidget {
  const Task12({super.key});

  @override
  State<Task12> createState() => _Task12State();
}

class _Task12State extends State<Task12> {
  bool _choiceSelected = false;
  bool _filterSelected = true;

  final Set<String> _filters = {'Filter 1', 'Filter 3'};
  final List<String> _inputChips = ['Filter 1', 'Filter 2', 'Filter 3'];
  final Set<String> _suggestions = {'Suggestion 2'};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Chips'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(18, 12, 18, 18),
        children: [
          Center(
            child: Column(
              children: [
                InputChip(
                  avatar: const Icon(Icons.accessible_forward,
                      size: 18, color: Color(0xFF2563EB)),
                  label: const Text('Input'),
                  onPressed: () {},
                  onDeleted: () {},
                ),
                const SizedBox(height: 10),
                ChoiceChip(
                  label: const Text('Choice'),
                  selected: _choiceSelected,
                  onSelected: (v) => setState(() => _choiceSelected = v),
                ),
                const SizedBox(height: 10),
                FilterChip(
                  label: const Text('Filter'),
                  selected: _filterSelected,
                  showCheckmark: true,
                  onSelected: (v) => setState(() => _filterSelected = v),
                ),
                const SizedBox(height: 10),
                ActionChip(
                  avatar: const Icon(Icons.pets,
                      size: 18, color: Color(0xFF2563EB)),
                  label: const Text('Chip'),
                  onPressed: () {},
                ),
                const SizedBox(height: 10),
                InputChip(
                  avatar: const Icon(Icons.accessible_forward,
                      size: 18, color: Color(0xFF2563EB)),
                  label: const Text('Chip'),
                  onPressed: () {},
                  onDeleted: () {},
                ),
                const SizedBox(height: 10),
                const InputChip(
                  avatar: Icon(Icons.accessible_forward,
                      size: 18, color: Color(0xFF9CA3AF)),
                  label: Text('Disable'),
                  isEnabled: false,
                  onDeleted: null,
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Container(height: 1, color: const Color(0xFF111827).withOpacity(0.08)),
          const SizedBox(height: 18),
          const Center(
            child: Text(
              'Filter chip',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            alignment: WrapAlignment.center,
            children: ['Filter 1', 'Filter 2', 'Filter 3'].map((label) {
              final selected = _filters.contains(label);
              return FilterChip(
                label: Text(label),
                selected: selected,
                showCheckmark: true,
                onSelected: (v) {
                  setState(() {
                    if (v) {
                      _filters.add(label);
                    } else {
                      _filters.remove(label);
                    }
                  });
                },
              );
            }).toList(),
          ),
          const SizedBox(height: 18),
          const Center(
            child: Text(
              'Input chip',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            alignment: WrapAlignment.center,
            children: _inputChips.map((label) {
              return InputChip(
                label: Text(label),
                onPressed: () {},
                onDeleted: () => setState(() => _inputChips.remove(label)),
              );
            }).toList(),
          ),
          const SizedBox(height: 18),
          const Center(
            child: Text(
              'Suggestion chip',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            alignment: WrapAlignment.center,
            children: ['Suggestion 1', 'Suggestion 2', 'Suggestion 3'].map((s) {
              final selected = _suggestions.contains(s);
              return ChoiceChip(
                label: Text(s),
                selected: selected,
                onSelected: (v) {
                  setState(() {
                    if (v) {
                      _suggestions.add(s);
                    } else {
                      _suggestions.remove(s);
                    }
                  });
                },
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

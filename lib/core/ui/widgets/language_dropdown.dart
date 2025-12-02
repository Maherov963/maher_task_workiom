import 'package:flutter/material.dart';

class LanguageDropdown extends StatefulWidget {
  final String initialValue;
  final List<String> options;
  final ValueChanged<String>? onChanged;

  const LanguageDropdown({
    super.key,
    required this.initialValue,
    required this.options,
    this.onChanged,
  });

  @override
  State<LanguageDropdown> createState() => _LanguageDropdownState();
}

class _LanguageDropdownState extends State<LanguageDropdown> {
  late String selected;

  @override
  void initState() {
    super.initState();
    selected = widget.initialValue;
  }

  @override
  Widget build(BuildContext context) {
    return DropdownButtonHideUnderline(
      child: DropdownButton<String>(
        value: selected,
        icon: const Icon(Icons.keyboard_arrow_down, size: 18),
        onChanged: (value) {
          if (value == null) return;
          setState(() => selected = value);
          widget.onChanged?.call(value);
        },
        items: widget.options.map((lang) {
          return DropdownMenuItem(
            value: lang,
            child: Row(
              children: [
                const Icon(Icons.language, size: 18, color: Colors.grey),
                const SizedBox(width: 6),
                Text(
                  lang,
                  style: const TextStyle(
                    color: Colors.black87,
                    fontSize: 15,
                  ),
                ),
              ],
            ),
          );
        }).toList(),
        selectedItemBuilder: (context) {
          return widget.options.map((lang) {
            return Row(
              children: [
                const Icon(Icons.language, size: 18, color: Colors.grey),
                const SizedBox(width: 6),
                Text(
                  selected,
                  style: const TextStyle(
                    color: Colors.black87,
                    fontSize: 15,
                  ),
                ),
              ],
            );
          }).toList();
        },
      ),
    );
  }
}

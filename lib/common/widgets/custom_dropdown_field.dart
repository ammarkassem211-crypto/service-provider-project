
import 'package:flutter/material.dart';
class CustomDropdownField<T> extends StatefulWidget {
  final String hint;
  final IconData icon;
  final List<DropdownMenuItem<T>> items;
  final T? value;
  final ValueChanged<T?>? onChanged;

  const CustomDropdownField({
    super.key,
    required this.hint,
    required this.icon,
    required this.items,
    this.value,
    this.onChanged,
  });

  @override
  State<CustomDropdownField<T>> createState() => _CustomDropdownFieldState<T>();
}

class _CustomDropdownFieldState<T> extends State<CustomDropdownField<T>> {
 
  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: _focusNode.hasFocus ? Colors.orange : Colors.grey,
          width: 1.5,
        ),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<T>(
          focusNode: _focusNode, 
          isExpanded: true,
          value: widget.value,
          hint: Row(
            children: [
              Icon(widget.icon, color: Colors.orange, size: 20),
              const SizedBox(width: 10),
              Text(
                widget.hint,
                style: const TextStyle(color: Colors.grey, fontSize: 12),
              ),
            ],
          ),
          icon: const Icon(Icons.keyboard_arrow_down, color: Colors.orange),
          items: widget.items,
          onChanged: (newValue) {
            if (widget.onChanged != null) {
              widget.onChanged!(newValue);
            }
            _focusNode.unfocus();
          },
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

class CustomTextField8 extends StatefulWidget {
  final String hint;
  final IconData prefixIcon;
  final bool isPassword;
  final bool isObscure;
  final String? Function(String?)? validator;
  final VoidCallback? onVisibilityToggle;
  final bool hasPrefixDivider;
  final String? prefixText;
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final int maxLines;

  const CustomTextField8({
    super.key,
    required this.hint,
    required this.prefixIcon,
    this.isPassword = false,
    this.isObscure = false,
    this.validator,
    this.onVisibilityToggle,
    this.hasPrefixDivider = false,
    this.prefixText,
    this.controller,
    this.keyboardType,
    this.maxLines = 1,
  });

  @override
  State<CustomTextField8> createState() => _CustomTextField8State();
}

class _CustomTextField8State extends State<CustomTextField8> {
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
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: _focusNode.hasFocus ? Colors.orange : Colors.grey,
          width: 1.5, 
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: TextFormField(
        focusNode: _focusNode,
        controller: widget.controller,
        obscureText: widget.isPassword ? widget.isObscure : false,
        maxLines: widget.maxLines,
        keyboardType: widget.keyboardType,
        validator: widget.validator,
        decoration: InputDecoration(
          border: InputBorder.none,
          hintText: widget.hint,
          hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
          prefixIcon: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(width: 10),
              Icon(widget.prefixIcon, color: Colors.orange),
              if (widget.hasPrefixDivider) ...[
                const SizedBox(width: 8),
                Text(
                  widget.prefixText ?? "",
                  style: const TextStyle(
                      color: Colors.orange, fontWeight: FontWeight.bold),
                ),
                Container(
                  height: 24,
                  width: 1,
                  color: Colors.grey,
                  margin: const EdgeInsets.symmetric(horizontal: 8),
                ),
              ],
            ],
          ),
          suffixIcon:
           widget.isPassword? IconButton(
            icon: Icon(
              widget.isObscure ? Icons.visibility_off_outlined : Icons.visibility_outlined,
              color: widget.isObscure ? Colors.grey : Colors.orange,
        ),
        onPressed: widget.onVisibilityToggle,
      )
    : null,
        ),
      ),
    );
  }
}
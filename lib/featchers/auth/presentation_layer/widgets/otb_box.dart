import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class OtpBox extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final FocusNode? nextFocusNode;

  const OtpBox({
    super.key,
    required this.controller,
    required this.focusNode,
    this.nextFocusNode,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 85,
      child: TextFormField(
        
        controller: controller,
        focusNode: focusNode,
        maxLength: 1,
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),

        decoration: const InputDecoration(
          hintText: "-",
          counterText: "",
          border: OutlineInputBorder(),
        ),

        inputFormatters: [
          FilteringTextInputFormatter.digitsOnly,
          LengthLimitingTextInputFormatter(1),
        ],

        validator: (value) {
          if (value == null || value.isEmpty) {
            return "";
          }
          return null;
        },

        onChanged: (value) {
          if (value.isNotEmpty) {
            nextFocusNode?.requestFocus();
          }
        },
      ),
    );
  }
}

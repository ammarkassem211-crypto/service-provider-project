import 'package:flutter/material.dart';

class InfoRowWidget extends StatefulWidget {
  final IconData icon;
  final String text;

  const InfoRowWidget({
    Key? key,
    required this.icon,
    required this.text,
  }) : super(key: key);

  @override
  State<InfoRowWidget> createState() => _InfoRowWidgetState();
}

class _InfoRowWidgetState extends State<InfoRowWidget> {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(widget.icon, size: 18, color: Colors.orange),
        const SizedBox(width: 5),
        Expanded(
          child: Text(
            widget.text,
            style: const TextStyle(color: Colors.grey),
          ),
        ),
      ],
    );
  }
}

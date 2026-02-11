
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/svg.dart';
import 'package:service_provider/core/const/appcolors.dart';

class ContactButton extends StatelessWidget {
  final String svgPath;
  final String label;
  final VoidCallback onTap;

  const ContactButton({
    required this.svgPath,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        height: 55,
        width: 90,
        decoration: BoxDecoration(
          border: Border.all(color:AppColors.accentOrange.withOpacity(0.5)),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              svgPath,
              height: 20,
              width: 20,
            ),
            //Icon(icon, color: Colors.orange, size: 20),
            const SizedBox(width: 5),
            Text(
              label,
              style: const TextStyle(color:AppColors.accentOrange, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}
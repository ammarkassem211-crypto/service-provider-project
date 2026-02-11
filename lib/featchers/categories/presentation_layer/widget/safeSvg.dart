import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:service_provider/core/const/appcolors.dart';

class SafeSvg extends StatelessWidget {
  final String? svg;
  final bool isSelected;

  const SafeSvg({
    Key? key,
    required this.svg,
    required this.isSelected,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    try {
      if (svg == null) throw Exception();
      return SvgPicture.string(
        svg!,
        width: 30,
        height: 30,
        colorFilter: ColorFilter.mode(
          isSelected
              ? AppColors.accentOrange
              : Colors.grey.shade400,
          BlendMode.srcIn,
        ),
      );
    } catch (_) {
      return Icon(
        Icons.category,
        color: isSelected
            ? AppColors.accentOrange
            : Colors.grey.shade400,
      );
    }
  }
}

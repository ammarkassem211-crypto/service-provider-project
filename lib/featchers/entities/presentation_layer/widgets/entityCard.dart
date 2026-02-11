
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:service_provider/core/const/appcolors.dart';
import 'package:service_provider/featchers/entities/data_layer/model/govermentModel.dart';
import 'package:service_provider/featchers/entities/presentation_layer/widgets/e.dart';

class EntityCard extends StatelessWidget {
  final String name;
  final String icon;
  final List<SocialLinks> socialLinks;

  const EntityCard({
    super.key,
    required this.name,
    required this.icon,
    required this.socialLinks,
  });

  @override
  Widget build(BuildContext context) {
    return 
    InkWell(
      onTap: () => showModalBottomSheet(
        context: context,
        builder: (context) => E(socialLinks: socialLinks, governmentName: name),
      ),
      child: Container(
        width: 160,
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color:AppColors.darkGreen,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            SvgPicture.string(
              icon,
              color: AppColors.ContainerColor,
              width: 28,
              height: 28,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                name,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color:AppColors.textWhite,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  height: 1.1,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

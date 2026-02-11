import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:service_provider/core/const/appcolors.dart';
import 'package:service_provider/featchers/entities/presentation_layer/widgets/BuildLinkButton.dart';

class E extends StatelessWidget {
  final List<dynamic> socialLinks; 
  final String governmentName;

  const E({
    super.key,
    required this.socialLinks,
    required this.governmentName,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;

    return Container(
      height: height * 0.25,
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: AppColors.textWhite,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
         
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.account_balance, color: Colors.blueGrey),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        governmentName,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ),
          const SizedBox(height: 25),
          
        
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: socialLinks.map((link) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: BuildLinkButton(context: context,link: link),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
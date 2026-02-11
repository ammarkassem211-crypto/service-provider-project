
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class Catrgoriesmodel {
  final int? id;
  final String? name;
  final String? description;
  final String? svgImage;

  final Widget? svgWidget;

  Catrgoriesmodel({
    this.id,
    this.name,
    this.description,
    this.svgImage,
    this.svgWidget,
  });

  factory Catrgoriesmodel.fromJson(Map<String, dynamic> json) {
    final svg = json['svg_image']?.toString();

    return Catrgoriesmodel(
      id: json['id'] is int ? json['id'] : null,
      name: json['name']?.toString(),
      description: json['description']?.toString(),
      svgImage: svg,
      svgWidget: svg != null && svg.trim().startsWith('<svg')
          ? SvgPicture.string(
              svg,
              width: 30,
              height: 30,
              fit: BoxFit.contain,
            )
          : null,
    );
  }
}


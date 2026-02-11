import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:service_provider/core/const/appcolors.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class PromoBanner extends StatefulWidget {
  final List<String> images;
  final Duration autoPlayInterval;

  const PromoBanner({
    super.key,
    required this.images,
    this.autoPlayInterval = const Duration(seconds: 3),
  });

  @override
  State<PromoBanner> createState() => _PromoBannerState();
}

class _PromoBannerState extends State<PromoBanner> {
  int activeIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CarouselSlider(
          options: CarouselOptions(
            height: 160.0,
            autoPlay: true,
            autoPlayInterval: widget.autoPlayInterval,
            enlargeCenterPage: true,
            viewportFraction: 0.9,
            aspectRatio: 16 / 9,
            onPageChanged: (index, reason) {
              setState(() => activeIndex = index);
            },
          ),
          items: widget.images.map((img) {
            return Builder(
              builder: (BuildContext context) {
                return Container(
                  width: MediaQuery.of(context).size.width,
                  margin: const EdgeInsets.symmetric(horizontal: 5.0),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: Colors.black12,
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(15),
                    child: Image.network(
                      img,
                      fit: BoxFit.fill,
                      errorBuilder: (c, e, s) =>
                          const Icon(Icons.image, size: 80, color: Colors.white24),
                    ),
                  ),
                );
              },
            );
          }).toList(),
        ),

        const SizedBox(height: 12),

        AnimatedSmoothIndicator(
          activeIndex: activeIndex,
          count: widget.images.length,
          effect: ExpandingDotsEffect(
            spacing: 6,
            radius: 8,
            dotWidth: 8,
            dotHeight: 8,
            activeDotColor:AppColors.accentOrange,
            dotColor: AppColors.hintSearch,
          ),
        ),
      ],
    );
  }
}

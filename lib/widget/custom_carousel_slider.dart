import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class CustomCarouselSlider extends StatefulWidget {
  final List<String> imageUrls;
  final double height;
  final double width;
  final bool autoplay;
  final Duration autoplayDuration;
  final bool showIndicators;
  final Color indicatorActiveColor;
  final Color indicatorInactiveColor;
  final EdgeInsets margin;
  final BorderRadius borderRadius;
  final BoxFit fit;
  final Function(int index)? onImageTap;

  const CustomCarouselSlider({
    Key? key,
    required this.imageUrls,
    required this.height,
    required this.width,
    this.autoplay = true,
    this.autoplayDuration = const Duration(seconds: 3),
    this.showIndicators = true,
    this.indicatorActiveColor = Colors.white,
    this.indicatorInactiveColor = Colors.grey,
    this.margin = const EdgeInsets.all(8.0),
    this.borderRadius = const BorderRadius.all(Radius.circular(8.0)),
    this.fit = BoxFit.cover,
    required this.onImageTap,
  }) : super(key: key);

  @override
  State<CustomCarouselSlider> createState() => _CustomCarouselSliderState();
}

class _CustomCarouselSliderState extends State<CustomCarouselSlider> {
  late PageController _pageController;
  int _currentIndex = 0;
  Timer? _autoplayTimer;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();

    if (widget.autoplay && widget.imageUrls.isNotEmpty) {
      _startAutoplay();
    }
  }

  @override
  void dispose() {
    _autoplayTimer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  void _startAutoplay() {
    _autoplayTimer = Timer.periodic(widget.autoplayDuration, (timer) {
      if (_currentIndex < widget.imageUrls.length - 1) {
        _currentIndex++;
      } else {
        _currentIndex = 0;
      }

      if (_pageController.hasClients) {
        _pageController.animateToPage(
          _currentIndex,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  void _stopAutoplay() {
    _autoplayTimer?.cancel();
  }

  void _onPageChanged(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: widget.height,
      width: widget.width,
      margin: widget.margin,
      child: Stack(
        children: [
          // Main carousel
          GestureDetector(
            // onPanDown: (_) => _stopAutoplay(),
            // onPanEnd: (_) {
            //   if (widget.autoplay) {
            //     _startAutoplay();
            //   }
            // },
            child: PageView.builder(
              controller: _pageController,
              onPageChanged: _onPageChanged,
              itemCount: widget.imageUrls.length,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    if (widget.onImageTap != null) {
                      widget.onImageTap!(index);
                    }
                  },
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 4.0),
                    child: ClipRRect(
                      borderRadius: widget.borderRadius,
                      child: CachedNetworkImage(
                        imageUrl: widget.imageUrls[index],
                        fit: widget.fit,
                        width: widget.width,
                        height: widget.height,
                        placeholder: (context, url) => Container(
                          color: Colors.white10,
                          child: Center(
                            child: LoadingAnimationWidget.dotsTriangle(
                              color: Colors.green,
                              size: 50,
                            ),
                          ),
                        ),
                        errorWidget: (context, url, error) => Container(
                          color: Colors.white10,
                          child: const Center(
                            child: Icon(
                              Icons.error_outline,
                              size: 50,
                              color: Colors.green,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          // Indicators
          if (widget.showIndicators && widget.imageUrls.length > 1)
            Positioned(
              bottom: 16,
              left: 0,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: widget.imageUrls.asMap().entries.map((entry) {
                  return Container(
                    width: 10,
                    height: 10,
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: _currentIndex == entry.key
                          ? widget.indicatorActiveColor
                          : widget.indicatorInactiveColor,
                    ),
                  );
                }).toList(),
              ),
            ),
        ],
      ),
    );
  }
}

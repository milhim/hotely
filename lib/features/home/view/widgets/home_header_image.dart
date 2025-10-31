import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:hotely/core/theme/app_theme.dart';

class HomeHeaderImage extends StatelessWidget {
  final String imageUrl;
  const HomeHeaderImage({super.key, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    final hasImage = imageUrl.trim().isNotEmpty;
    return ClipRRect(
      borderRadius: const BorderRadius.only(topLeft: Radius.circular(12), topRight: Radius.circular(12)),
      child: AspectRatio(
        aspectRatio: 16 / 9,
        child: hasImage
            ? CachedNetworkImage(
                imageUrl: imageUrl,
                fit: BoxFit.cover,
                errorWidget: (context, url, error) {
                  return Container(
                    color: AppThemes.lightAccent.withOpacity(0.4),
                    child: const Center(
                      child: Icon(Icons.hotel, size: 48, color: Colors.white),
                    ),
                  );
                },
              )
            : Container(
                color: AppThemes.lightAccent.withOpacity(0.4),
                child: const Center(
                  child: Icon(Icons.hotel, size: 48, color: Colors.white),
                ),
              ),
      ),
    );
  }
}

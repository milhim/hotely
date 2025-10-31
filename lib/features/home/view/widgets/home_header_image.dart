import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:hotely/core/theme/app_theme.dart';
import 'package:hotely/features/home/view/widgets/no_image_widget.dart';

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
                  return const NoImageWidget();
                },
              )
            : const NoImageWidget(),
      ),
    );
  }
}

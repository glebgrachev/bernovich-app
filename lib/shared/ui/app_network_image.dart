import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import 'app_loader.dart';

/// Cached network image with empty-URL guard, placeholder, and error fallback.
class AppNetworkImage extends StatelessWidget {
  const AppNetworkImage({
    super.key,
    required this.imageUrl,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.borderRadius = BorderRadius.zero,
  });

  final String? imageUrl;
  final double? width;
  final double? height;
  final BoxFit fit;
  final BorderRadius borderRadius;

  @override
  Widget build(BuildContext context) {
    final normalized = imageUrl?.trim() ?? '';
    final Widget content = normalized.isEmpty
        ? _buildFallback()
        : CachedNetworkImage(
            imageUrl: normalized,
            width: width,
            height: height,
            fit: fit,
            fadeInDuration: const Duration(milliseconds: 120),
            fadeOutDuration: const Duration(milliseconds: 120),
            placeholder: (_, __) => Container(
              width: width,
              height: height,
              color: const Color(0xFFF8F5F5),
              child: const AppLoader(size: 20.0, strokeWidth: 2.0),
            ),
            errorWidget: (_, __, ___) => _buildFallback(),
          );

    if (borderRadius == BorderRadius.zero) {
      return content;
    }
    return ClipRRect(borderRadius: borderRadius, child: content);
  }

  Widget _buildFallback() {
    return Container(
      width: width,
      height: height,
      color: const Color(0xFFF6F6F6),
      alignment: Alignment.center,
      child: const Icon(
        Icons.image_not_supported_outlined,
        color: Color(0xFFBDBDBD),
        size: 20.0,
      ),
    );
  }
}

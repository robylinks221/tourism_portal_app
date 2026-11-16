import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

/// Drop-in replacement for the common Image.network API used on Tourist Guide cards.
/// Photos are persisted in the device cache by CachedNetworkImageProvider.
class FastNetworkImage extends StatelessWidget {
  const FastNetworkImage(
    this.src, {
    super.key,
    this.width,
    this.height,
    this.fit,
    this.alignment = Alignment.center,
    this.color,
    this.colorBlendMode,
    this.repeat = ImageRepeat.noRepeat,
    this.centerSlice,
    this.matchTextDirection = false,
    this.gaplessPlayback = false,
    this.filterQuality = FilterQuality.low,
    this.semanticLabel,
    this.excludeFromSemantics = false,
    this.scale = 1.0,
    this.headers,
    this.loadingBuilder,
    this.errorBuilder,
    this.frameBuilder,
    this.cacheWidth,
    this.cacheHeight,
    this.opacity,
    this.isAntiAlias = false,
  });

  final String src;
  final double? width, height, scale;
  final BoxFit? fit;
  final AlignmentGeometry alignment;
  final Color? color;
  final BlendMode? colorBlendMode;
  final ImageRepeat repeat;
  final Rect? centerSlice;
  final bool matchTextDirection,
      gaplessPlayback,
      excludeFromSemantics,
      isAntiAlias;
  final FilterQuality filterQuality;
  final String? semanticLabel;
  final Map<String, String>? headers;
  final ImageLoadingBuilder? loadingBuilder;
  final ImageErrorWidgetBuilder? errorBuilder;
  final ImageFrameBuilder? frameBuilder;
  final int? cacheWidth, cacheHeight;
  final Animation<double>? opacity;

  @override
  Widget build(BuildContext context) {
    if (src.trim().isEmpty) {
      return errorBuilder?.call(context, StateError('Empty image URL'), null) ??
          _placeholder(context);
    }

    final provider = ResizeImage.resizeIfNeeded(
      cacheWidth,
      cacheHeight,
      CachedNetworkImageProvider(src, headers: headers, scale: scale ?? 1),
    );

    return Image(
      image: provider,
      width: width,
      height: height,
      fit: fit,
      alignment: alignment,
      color: color,
      colorBlendMode: colorBlendMode,
      repeat: repeat,
      centerSlice: centerSlice,
      matchTextDirection: matchTextDirection,
      gaplessPlayback: gaplessPlayback,
      filterQuality: filterQuality,
      semanticLabel: semanticLabel,
      excludeFromSemantics: excludeFromSemantics,
      opacity: opacity,
      isAntiAlias: isAntiAlias,
      errorBuilder:
          errorBuilder ?? (context, error, stack) => _placeholder(context),
      loadingBuilder: loadingBuilder,
      frameBuilder:
          frameBuilder ??
          (context, child, frame, wasSynchronouslyLoaded) {
            if (wasSynchronouslyLoaded || frame != null) return child;
            return _placeholder(context);
          },
    );
  }

  Widget _placeholder(BuildContext context) => Container(
    width: width,
    height: height,
    color: Theme.of(context).colorScheme.surfaceContainerHighest,
    alignment: Alignment.center,
    child: Icon(
      Icons.image_outlined,
      size: 24,
      color: Theme.of(
        context,
      ).colorScheme.onSurfaceVariant.withValues(alpha: .35),
    ),
  );
}

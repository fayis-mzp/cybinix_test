import 'package:cached_network_image/cached_network_image.dart';
import 'package:cybnix_test/core/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:redacted/redacted.dart';

class BannerSection extends StatelessWidget {
  final String? image;
  final bool isLoad;
  const BannerSection({super.key, this.image, this.isLoad = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(16),
      height: 114,
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
        color: AppColors.white,
        boxShadow: [
          BoxShadow(
            color: AppColors.grey92.withValues(alpha: 0.1),
            offset: const Offset(0, 4),
            blurRadius: 25,
            spreadRadius: 0,
          ),
        ],
        borderRadius: BorderRadius.circular(10),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: CachedNetworkImage(
          height: 114,

          width: MediaQuery.of(context).size.width,

          imageUrl: image!,

          placeholder: (context, url) => Center(
            child: Container(
              width: MediaQuery.of(context).size.width,
              height: 176,
            ),
          ),
          errorWidget: (context, url, error) => const Icon(Icons.broken_image),
          fit: BoxFit.cover,
        ),
      ),
    ).redacted(
      context: context,
      redact: isLoad,

      configuration: RedactedConfiguration(
        defaultBorderRadius: BorderRadius.circular(10),
        redactedColor: Colors.grey[300],
      ),
    );
  }
}

import 'package:cached_network_image/cached_network_image.dart';
import 'package:cybnix_test/core/dependency%20container/dependecy_injection.dart';
import 'package:cybnix_test/core/utils/app_colors.dart';
import 'package:cybnix_test/core/utils/app_images.dart';
import 'package:cybnix_test/core/widgets/app_texts.dart';
import 'package:cybnix_test/core/widgets/sized_box.dart';
import 'package:cybnix_test/features/Main%20Home%20Holder/wish%20list/presentation/bloc/wish_list_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:redacted/redacted.dart';

class ProductCard extends StatelessWidget {
  final String? image;
  final String? oldPrice;
  final num? price;
  final num? rating;
  final String? name;
  final bool load;
  final int productId;
  const ProductCard({
    super.key,
    this.image,
    this.oldPrice,
    this.price,
    this.rating,
    this.name,
    this.load = false,
    required this.productId,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: CachedNetworkImage(
                height: 176,
                width: MediaQuery.of(context).size.width,
                imageUrl: image!,
                placeholder: (context, url) => Center(
                  child:
                      Container(
                        width: MediaQuery.of(context).size.width,
                        height: 176,
                      ).redacted(
                        context: context,
                        redact: load,
                        configuration: RedactedConfiguration(
                          redactedColor: Colors.grey,
                        ),
                      ),
                ),
                errorWidget: (context, url, error) =>
                    const Icon(Icons.broken_image),
                fit: BoxFit.cover,
              ),
            ),
            Positioned(
              top: 8,
              right: 8,
              child:
                  IconButton(
                    onPressed: () {
                      sl<WishListBloc>().add(
                        AddOrRemoveWishListEvent(
                          productId: productId,
                          image: image,
                          name: name,
                          oldPrice: oldPrice,
                          price: price,
                          rating: rating,
                        ),
                      );
                    },
                    icon: SvgPicture.asset(AppImages.favoriteIcon),
                  ).redacted(
                    context: context,
                    redact: load,
                    configuration: RedactedConfiguration(
                      redactedColor: Colors.grey,
                    ),
                  ),
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 6.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  HeeboText(
                    "₹${oldPrice}",
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    decoration: TextDecoration.lineThrough,
                    color: AppColors.grey79,
                  ),
                  HorizontalWidth(6),
                  HeeboText(
                    "₹${price}",
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.blue5E,
                  ),
                  const Spacer(),
                  SvgPicture.asset(AppImages.ratingIcon),
                  HorizontalWidth(5),
                  HeeboText(
                    "${rating}",
                    fontSize: 14,
                    fontWeight: FontWeight.w400,

                    color: AppColors.blue1D,
                  ),
                ],
              ),
              VerticalHeight(4),
              HeeboText(
                name ?? "",
                fontSize: 14,
                fontWeight: FontWeight.w500,

                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    ).redacted(
      context: context,
      redact: load,
      configuration: RedactedConfiguration(redactedColor: Colors.grey),
    );
  }
}

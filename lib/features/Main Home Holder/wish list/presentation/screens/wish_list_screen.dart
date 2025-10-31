import 'package:cybnix_test/core/utils/app_colors.dart';
import 'package:cybnix_test/core/widgets/app_texts.dart';
import 'package:cybnix_test/features/Main%20Home%20Holder/home/presentation/widgets/product_card.dart';
import 'package:cybnix_test/features/Main%20Home%20Holder/wish%20list/presentation/bloc/wish_list_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class WishListScreen extends StatefulWidget {
  const WishListScreen({super.key});

  @override
  State<WishListScreen> createState() => _WishListScreenState();
}

class _WishListScreenState extends State<WishListScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 100,
        backgroundColor: AppColors.white,
        leading: SizedBox(),
        titleSpacing: -30,
        title: HeeboText("Wishlist", fontSize: 18, fontWeight: FontWeight.w500),
      ),
      body: BlocBuilder<WishListBloc, WishListState>(
        builder: (context, state) {
          return state.wishList.isNotEmpty
              ? GridView.builder(
                  shrinkWrap: true,
                  physics: BouncingScrollPhysics(),
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: state.wishList.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 20,
                    childAspectRatio: 0.72,
                  ),
                  itemBuilder: (context, index) {
                    final product = state.wishList[index];
                    return ProductCard(
                      image: product.featuredImage,
                      oldPrice: product.discount,
                      price: product.salePrice,
                      rating: product.avgRating,
                      name: product.name,
                      productId: product.id!,
                    );
                  },
                )
              : Center(child: OxygenText("Empty", fontSize: 20));
        },
      ),
    );
  }
}

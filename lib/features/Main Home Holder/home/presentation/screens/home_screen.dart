import 'package:cybnix_test/core/dependency%20container/dependecy_injection.dart';
import 'package:cybnix_test/core/utils/app_colors.dart';
import 'package:cybnix_test/core/widgets/app_texts.dart';
import 'package:cybnix_test/core/widgets/search_field.dart';
import 'package:cybnix_test/core/widgets/sized_box.dart';
import 'package:cybnix_test/features/Main%20Home%20Holder/home/presentation/bloc/home_bloc.dart';
import 'package:cybnix_test/features/Main%20Home%20Holder/home/presentation/widgets/banner.dart';
import 'package:cybnix_test/features/Main%20Home%20Holder/home/presentation/widgets/product_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  PageController pageController = PageController();
  HomeBloc homeBloc = sl<HomeBloc>();

  @override
  void initState() {
    homeBloc.add(GetBannersEvent());
    homeBloc.add(GetAllProductsEvent());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          physics: BouncingScrollPhysics(),
          children: [
            VerticalHeight(30),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: SearchField(
                onSubmitted: (val) {
                  homeBloc.add(SearchProductsEvent(searchString: val));
                  // show result in search screen (currently design not available)
                },
              ),
            ),
            VerticalHeight(10),
            BlocBuilder<HomeBloc, HomeState>(
              builder: (context, state) {
                return state.bannerList.isNotEmpty
                    ? Column(
                        children: [
                          SizedBox(
                            height: 200,
                            child: PageView.builder(
                              itemCount: state.bannerList.length,
                              controller: pageController,
                              physics: BouncingScrollPhysics(),
                              scrollDirection: Axis.horizontal,
                              itemBuilder: (context, index) {
                                return BannerSection(
                                  image: state.bannerList[index].image,
                                  isLoad: state.bannersLoad,
                                );
                              },
                            ),
                          ),
                          Center(
                            child: SmoothPageIndicator(
                              controller: pageController,
                              count: state.bannerList.length,
                              effect: ExpandingDotsEffect(
                                dotHeight: 6,
                                dotWidth: 6,
                                dotColor: AppColors.green2B.withValues(
                                  alpha: 0.10,
                                ),
                                activeDotColor: AppColors.green2B,
                              ),
                              onDotClicked: (index) {},
                            ),
                          ),
                        ],
                      )
                    : SizedBox.shrink();
              },
            ),

            VerticalHeight(30),
            Padding(
              padding: const EdgeInsets.only(left: 16),
              child: HeeboText(
                "Popular Product",
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
            ),
            VerticalHeight(10),

            BlocBuilder<HomeBloc, HomeState>(
              builder: (context, state) {
                return GridView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: state.allProductsList.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 20,
                    childAspectRatio: state.allProductsLoad ? 0.62 : 0.72,
                  ),
                  itemBuilder: (context, index) {
                    final product = state.allProductsList[index];
                    return ProductCard(
                      image: product.featuredImage,
                      oldPrice: product.discount,
                      price: product.salePrice,
                      rating: product.avgRating,
                      name: product.name,
                      load: state.allProductsLoad,
                      productId: product.id!,
                    );
                  },
                );
              },
            ),

            VerticalHeight(50),
            Padding(
              padding: const EdgeInsets.only(left: 16),
              child: HeeboText(
                "Latest Product",
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
            ),
            VerticalHeight(10),

            BlocBuilder<HomeBloc, HomeState>(
              builder: (context, state) {
                return GridView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: state.allProductsList.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 20,
                    childAspectRatio: state.allProductsLoad ? 0.62 : 0.72,
                  ),
                  itemBuilder: (context, index) {
                    final product = state.allProductsList[index];
                    return ProductCard(
                      image: product.featuredImage,
                      oldPrice: product.discount,
                      price: product.salePrice,
                      rating: product.avgRating,
                      name: product.name,
                      load: state.allProductsLoad,
                      productId: product.id!,
                    );
                  },
                );
              },
            ),
            VerticalHeight(30),
          ],
        ),
      ),
    );
  }
}

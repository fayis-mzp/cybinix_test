import 'package:cybnix_test/core/utils/app_colors.dart';
import 'package:cybnix_test/core/widgets/app_texts.dart';
import 'package:cybnix_test/features/Main%20Home%20Holder/home_holder.dart/presentation/bloc/home_holder_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

class AnimatedSelectedBar extends StatelessWidget {
  final String label;
  final String image;
  final int index;
  const AnimatedSelectedBar({
    super.key,
    required this.label,
    required this.image,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeHolderBloc, HomeHolderState>(
      builder: (context, state) {
        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: state.index == index ? AppColors.blue5E : Colors.transparent,
            borderRadius: BorderRadius.circular(30),
          ),
          child: Row(
            children: [
              SvgPicture.asset(
                image,
                colorFilter: ColorFilter.mode(
                  state.index == index ? AppColors.white : AppColors.grey92,
                  BlendMode.srcIn,
                ),
              ),
              AnimatedSize(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeOut,
                child: state.index == index
                    ? Padding(
                        padding: const EdgeInsets.only(left: 8),
                        child: LatoText(
                          label,
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: AppColors.white,
                        ),
                      )
                    : const SizedBox.shrink(),
              ),
            ],
          ),
        );
      },
    );
  }
}

import 'package:cybnix_test/core/services/routes/router_service.dart';
import 'package:cybnix_test/core/utils/app_colors.dart';
import 'package:flutter/material.dart';

class BackArrowButton extends StatelessWidget {
  const BackArrowButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: GestureDetector(
        onTap: () {
          navigationService.back();
        },
        child: Container(
          margin: EdgeInsets.only(left: 10),
          height: 46,
          width: 45,
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(7),
            boxShadow: [
              BoxShadow(
                color: AppColors.black.withValues(alpha: 0.20),
                offset: Offset(0, 3),
                blurRadius: 11,
                spreadRadius: 0,
              ),
            ],
          ),
          child: Icon(Icons.arrow_back, color: AppColors.grey80),
        ),
      ),
    );
  }
}

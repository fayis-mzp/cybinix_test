import 'package:cybnix_test/core/services/routes/router_service.dart';
import 'package:cybnix_test/core/widgets/app_texts.dart';
import 'package:cybnix_test/core/widgets/sized_box.dart';
import 'package:flutter/material.dart';

class ErrorDialog extends StatelessWidget {
  final String errorMsg;
  final Function()? onTap;
  const ErrorDialog(this.errorMsg, {Key? key, this.onTap}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
        ),
        padding: const EdgeInsets.all(10),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Align(
              alignment: Alignment.topRight,
              child: InkWell(
                onTap: () {
                  navigationService.back();
                },
                child: Icon(Icons.close),
              ),
            ),
            // SvgPicture.asset(AssetConstant.errorPopup),
            VerticalHeight(15),
            OxygenText(
              errorMsg,
              fontSize: 18,
              fontWeight: FontWeight.w500,
              textAlign: TextAlign.center,
            ),
            VerticalHeight(20),
          ],
        ),
      ),
    );
  }
}

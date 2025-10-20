import 'package:dev_utils/extensions/context_extensions.dart';
import 'package:ekoseller/core/components/app_button.dart';
import 'package:ekoseller/core/components/cart_card.dart';
import 'package:ekoseller/core/constant/image_path.dart';
import 'package:ekoseller/core/constant/svg_path.dart';
import 'package:flutter/material.dart';
import 'package:flutter_formik/flutter_formik.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:form_validator/form_validator.dart';
import 'package:go_router/go_router.dart';

import '../../../core/components/custom_input.dart';
import '../../../core/constant/route.constant.dart';
import '../../../core/themes/styles/styles.dart';

class Cart extends StatelessWidget {
  const Cart({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 17),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => context.canPop() ? context.pop() : null,
                    child: Icon(Icons.arrow_back, size: 24),
                  ),
                  SizedBox(width: 16),
                  Text("My Cart", style: headingBold.copyWith(fontSize: 20)),
                  Spacer(),
                  Row(
                    children: [
                      SvgPicture.asset(searchSvg, fit: BoxFit.scaleDown),
                      SizedBox(width: 16),
                      SvgPicture.asset(bagSvg, fit: BoxFit.scaleDown),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 26.h),
            Expanded(
              flex: 1,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 14),
                child: ListView.separated(
                  shrinkWrap: true,
                  itemBuilder: (context, index) {
                    return CartCard(image: men2Image, name: "Allen Solly Regular fit cotton", category: "shirt", price: 35000, discount: 15, quantity: 1, oldPrice: 42000);
                  },
                  separatorBuilder: (context, index) => SizedBox(height: 25.h),
                  itemCount: 6,
                ),
              ),
            ),
            Divider(),
            SizedBox(height: 31.h,),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  Row(
                    children: [
                      Text("Total", style: subheadingBold),
                      Spacer(),
                      Text(
                        "₦120,000",
                        style: subheadingRegular.copyWith(
                          fontFamily: "Aria",
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8),
                  AppButton(text: "Next", onTap: () {}),
                  SizedBox(height: 16),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

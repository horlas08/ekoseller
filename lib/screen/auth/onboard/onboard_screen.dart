import 'package:ekoseller/core/components/app_button.dart';
import 'package:ekoseller/core/constant/app_color.dart';
import 'package:ekoseller/core/constant/image_path.dart';
import 'package:ekoseller/core/constant/route.constant.dart';
import 'package:ekoseller/core/constant/svg_path.dart';
import 'package:ekoseller/core/themes/styles/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class OnboardScreen extends StatelessWidget {
  const OnboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Image.asset(onboardImage),
                SizedBox(height: 27.h),
                Text(
                  "Start your online shopping jouney with us",
                  style: headingRegular.copyWith(
                    fontSize: 22.sp,
                    color: AppColor.primaryColor,
                  ),
                  textAlign: TextAlign.center,
                ),
          
                SizedBox(height: 21.h),
                Text(
                  "Discover the ultimate shopping experience on Ekoseller! Explore top brands, deals, and products. Enjoy safe and fast delivery, easy returns, and personalized offers. sign up or  log in now and start shopping! ",
                  style: bodyTextRegular,
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 27.h),
                AppButton(text: "Get Started", onTap: () {
                  context.pushNamed(AuthRoute.register);
                }),
                SizedBox(height: 25.h),
                AppButton(
                  text: "Login",
                  textColor: Colors.black,
                  onTap: () {
                    context.pushNamed(AuthRoute.login);
                  },
                  isOutlined: true,
                ),
                SizedBox(height: 25.h),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Expanded(child: Divider(thickness: 1)),
                    const SizedBox(width: 8),
                    Text("or continue with"),
                    const SizedBox(width: 8),
                    const Expanded(child: Divider(thickness: 1)),
                  ],
                ),
                SizedBox(height: 25.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                  Container(
                    padding: EdgeInsets.all(10.h),

                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(6.5.h),
                        border: Border.all(color: AppColor.outline,)
                    ),

                    child: SvgPicture.asset(facebookSvg, fit: BoxFit.scaleDown),
                  ),
                  Container(
                    padding: EdgeInsets.all(10.h),

                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(6.5.h),
                        border: Border.all(color: AppColor.outline,)
                    ),

                    child: SvgPicture.asset(appleSvg, fit: BoxFit.scaleDown),
                  ),
                  Container(
                    padding: EdgeInsets.all(10.h),

                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(6.5.h),
                        border: Border.all(color: AppColor.outline,)
                    ),

                    child: SvgPicture.asset(googleSvg, fit: BoxFit.scaleDown),
                  ),
                ],),
                SizedBox(height: 28,)
              ],
            ),
          ),
        ),
      ),
    );
  }
}

import 'package:dev_utils/extensions/context_extensions.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:ekoseller/core/components/app_button.dart';
import 'package:ekoseller/core/components/custom_input.dart';
import 'package:ekoseller/core/constant/route.constant.dart';
import 'package:ekoseller/core/themes/styles/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_formik/flutter_formik.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:touchable_opacity/touchable_opacity.dart';
import 'package:wizard_stepper/wizard_stepper.dart';

import '../../../../core/constant/app_color.dart';
import '../../../core/constant/svg_path.dart';

class LoginScreen extends StatelessWidget with WizardStep {
  LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(

          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 10),
                child: Row(
                  children: [
                    TouchableOpacity(child: Icon(Icons.arrow_back_ios_new_outlined, size: 24,), onTap: () {
                      if(context.canPop())context.pop();
                    } ,),
                    Spacer(),
                    Text(
                      "Welcome back",
                      style: headingBold.copyWith(fontSize: 32.sp),
                    ),
                    Spacer(),
                  ],
                ),
              ),

              SizedBox(height: 33.5.h),

              Formik(

                initialValues: {},
                validationSchema: {},
                onSubmit: (payload, errors) {},
                child:
                    (
                    values,
                    isValid,
                    handleSubmit,
                    handleReset,
                    handleChange,
                    errors,
                    ) {
                  return Padding(
                    padding: const EdgeInsets.all(27.0),
                    child: Column(
                      children: [
                        CustomInput(
                          labelText: "Enter Email or Phone number",
                          hintText: '',
                          isPassword: true,
                          inputDecoration: InputDecoration(
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: AppColor.primaryColor,
                                width: 0.94,
                              ),
                              borderRadius: BorderRadius.circular(3.76),
                            ),
                            enabled: true,
                            border: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: AppColor.primaryColor,
                                width: 0.94,
                              ),
                              borderRadius: BorderRadius.circular(3.76),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: AppColor.primaryColor,
                                width: 0.94,
                              ),
                              borderRadius: BorderRadius.circular(3.76),
                            ),
                            contentPadding: EdgeInsets.symmetric(
                              vertical: 12,
                              horizontal: 13,
                            ),
                            prefixIcon: Icon(
                              Icons.email_outlined,
                              color: context.primaryColor,
                            ),
                            suffixIcon: false? Icon(
                              Icons.check_circle,
                              color: AppColor.primaryColor,
                            ): null,
                            hintText: 'Password must be 8 or above',
                          ),
                        ),
                        CustomInput(
                          labelText: "Enter Password",
                          inputDecoration: InputDecoration(
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: AppColor.primaryColor,
                                width: 0.94,
                              ),
                              borderRadius: BorderRadius.circular(3.76),
                            ),
                            enabled: true,
                            border: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: AppColor.primaryColor,
                                width: 0.94,
                              ),
                              borderRadius: BorderRadius.circular(3.76),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: AppColor.primaryColor,
                                width: 0.94,
                              ),
                              borderRadius: BorderRadius.circular(3.76),
                            ),
                            contentPadding: EdgeInsets.symmetric(
                              vertical: 12,
                              horizontal: 13,
                            ),
                            suffixIcon: Icon(
                              Icons.remove_red_eye_outlined,
                              color: AppColor.black,
                            ),
                            prefixIcon: Icon(
                              Icons.lock_outline,
                              color: context.primaryColor,
                            ),
                            hintText: 'Password must be 8 or above',
                          ),

                          hintText: 'Enter password confirmation',
                          hintStyle: TextStyle(height: 1),
                        ),
                        SizedBox(height: 32.h),
                        TouchableOpacity(
                          onTap: () {
                            context.pushNamed(AuthRoute.resetPassword);
                          },
                          child: Text.rich(
                              TextSpan(
                            text: "Forgot your password?",
                          
                                children: [
                                  TextSpan(
                                    text: " Click here",
                                    style: TextStyle(
                                      color: context.primaryColor
                                    )
                                  )
                                ]
                          ),
                            style: subheadingBold.copyWith(
                              fontSize: 12,
                          
                            ),
                          ),
                        ),
                        SizedBox(height: 49.h),
                        AppButton(
                          text: "Sign in",
                          onTap: () {
                            context.pushNamed(UserRoute.home);
                          },
                        ),
                        SizedBox(height: 25.h),
                        TouchableOpacity(
                          onTap: () {
                            context.pushNamed(AuthRoute.register);
                          },
                          child: Text.rich(
                            TextSpan(
                                text: "Don’t have an account?",

                                children: [
                                  TextSpan(
                                      text: " Sign up",
                                      style: TextStyle(
                                          color: context.primaryColor
                                      )
                                  )
                                ]
                            ),
                            style: subheadingBold.copyWith(
                              fontSize: 12,

                            ),
                          ),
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
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

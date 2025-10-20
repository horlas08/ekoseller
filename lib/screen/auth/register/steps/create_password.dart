import 'package:dev_utils/extensions/context_extensions.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:ekoseller/core/components/app_button.dart';
import 'package:ekoseller/core/components/custom_input.dart';
import 'package:ekoseller/core/constant/route.constant.dart';
import 'package:ekoseller/core/themes/styles/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_formik/flutter_formik.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:wizard_stepper/wizard_stepper.dart';

import '../../../../core/constant/app_color.dart';

class CreateAuthPasswordScreen extends StatelessWidget with WizardStep {
  CreateAuthPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Formik(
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
                        Text(
                          "Create a password",
                          style: headingBold.copyWith(fontSize: 32.sp),
                        ),
                        SizedBox(height: 7.5.h),
                        Text(
                          "The password must be 8 characters, including 1 uppercase letter, 1 number and 1 special character.",
                        ),
                        SizedBox(height: 33.5.h),

                        CustomInput(
                          labelText: "New password",
                          hintText: 'Enter new password',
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
                              Icons.lock_outline,
                              color: context.primaryColor,
                            ),
                            suffixIcon: Icon(
                              Icons.check_circle,
                              color: AppColor.primaryColor,
                            ),
                            hintText: 'Password must be 8 or above',
                          ),
                        ),
                        CustomInput(
                          labelText: "Confirm password",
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
                              Icons.check_circle,
                              color: AppColor.primaryColor,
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
                        AppButton(
                          text: "Continue",
                          onTap: () {
                            context.pushNamed(UserRoute.home);
                          },
                        ),
                      ],
                    ),
                  );
                },
          ),
        ),
      ),
    );
  }
}

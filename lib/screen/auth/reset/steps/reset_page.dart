import 'package:dev_utils/extensions/context_extensions.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:ekoseller/core/components/app_button.dart';
import 'package:ekoseller/core/components/custom_input.dart';
import 'package:ekoseller/core/themes/styles/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_formik/flutter_formik.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wizard_stepper/wizard_stepper.dart';

import '../../../../core/constant/app_color.dart';

class ResetPasswordPage extends StatelessWidget with WizardStep {
  final ValueNotifier<int> activeStep;
  ResetPasswordPage({super.key, required this.activeStep});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child:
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
                          Text(
                            "Password reset",
                            style: headingBold.copyWith(fontSize: 30.65.sp, height: 1.4),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: 12,),
                          Text("Please enter your registered email address to reset your password", textAlign: TextAlign.center,),
                          SizedBox(height: 30,),
                          CustomInput(
                            labelText: "Enter Email ",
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
                              suffixIcon: false ? Icon(
                                Icons.check_circle,
                                color: AppColor.primaryColor,
                              ): null,
                            ),
                          ),
                          SizedBox(height: 89.h,),
                          AppButton(text: "Continue", onTap: () {
                            activeStep.value = 1;
                          },),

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

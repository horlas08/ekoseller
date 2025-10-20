import 'package:dropdown_search/dropdown_search.dart';
import 'package:ekoseller/core/components/app_button.dart';
import 'package:ekoseller/core/components/custom_input.dart';
import 'package:ekoseller/core/themes/styles/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_formik/flutter_formik.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wizard_stepper/wizard_stepper.dart';

import '../../../../core/constant/app_color.dart';

class PersonalInformation extends StatelessWidget with WizardStep {
  final ValueNotifier<int> activeStep;
  PersonalInformation({super.key, required this.activeStep});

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
                            "Enter your personal information",
                            style: headingBold.copyWith(fontSize: 20.65.sp, height: 1.4),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: 30,),
                          CustomInput(labelText: "Full Name or Business name", hintText: 'Legal full name',),
                          DropdownSearch<String>(
                            items: (filter, loadProps) {
                              return ['Nigeria'];
                            },
                            decoratorProps: DropDownDecoratorProps(
                              decoration:  InputDecoration(
                                // isDense: true,
                                focusedBorder: OutlineInputBorder(
                                  borderSide: BorderSide(color: AppColor.grey40, width: 0.94),
                                  borderRadius: BorderRadius.circular(3.76),
                                ),
                                border: OutlineInputBorder(
                                  borderSide: BorderSide(color: AppColor.grey40, width: 0.94),
                                  borderRadius: BorderRadius.circular(3.76),
                                ),

                                isCollapsed: false,
                                hintText: "Select Country",
                                contentPadding: EdgeInsets.symmetric(
                                  vertical: 16.73.h,
                                  horizontal: 15.w,
                                ),
                              ),

                            ),
                          ),
                          CustomInput(labelText: "Email Address", hintText: 'enter your email address',),
                          CustomInput(labelText: "Phone Number", hintText: 'enter your phone number', isPhone: true, isCountryPicker: false, ),
                          DropdownSearch<String>(
                            items: (filter, loadProps) {
                              return ['Ajah Market'];
                            },
                            decoratorProps: DropDownDecoratorProps(
                              decoration:  InputDecoration(
                                // isDense: true,
                                focusedBorder: OutlineInputBorder(
                                  borderSide: BorderSide(color: AppColor.grey40, width: 0.94),
                                  borderRadius: BorderRadius.circular(3.76),
                                ),
                                border: OutlineInputBorder(
                                  borderSide: BorderSide(color: AppColor.grey40, width: 0.94),
                                  borderRadius: BorderRadius.circular(3.76),
                                ),

                                isCollapsed: false,
                                hintText: "Select Market",
                                contentPadding: EdgeInsets.symmetric(
                                  vertical: 16.73.h,
                                  horizontal: 15.w,
                                ),
                              ),

                            ),
                          ),
                          SizedBox(height: 67.h,),
                          AppButton(text: "Continue", onTap: () {
                            activeStep.value = 2;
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

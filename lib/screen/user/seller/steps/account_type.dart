import 'package:dev_utils/extensions/context_extensions.dart';
import 'package:ekoseller/core/components/app_button.dart';
import 'package:ekoseller/core/constant/image_path.dart';
import 'package:ekoseller/core/themes/styles/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wizard_stepper/wizard_stepper.dart';

class AccountType extends StatelessWidget with WizardStep {
  final ValueNotifier<int> activeStep;
  AccountType({super.key, required this.activeStep});

  @override
  Widget build(BuildContext context) {
    String role = "buyer";
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(accountTypeImage),
            Text(
              "Are you a buyer or seller",
              style: headingBold.copyWith(fontSize: 20.sp),
            ),
            Text(
              "please select one option",
              style: bodyTextRegular.copyWith(fontSize: 15.sp),
            ),
            SizedBox(height: 22.h),
            Row(
              // mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  child: RadioListTile<String>(
                    title: const Text("I’m a buyer"),
                    value: "buyer",

                    groupValue: role,
                    activeColor: context.primaryColor,
                    onChanged: (value) {},
                  ),
                ),
                Expanded(
                  child: RadioListTile<String>(
                    title: const Text("I’m a seller"),
                    value: "seller",
                    groupValue: role,
                    onChanged: (value) {},
                  ),
                ),

                // const SizedBox(height: 20),
              ],
            ),
            SizedBox(height: 22.h),
            Text(
              "By registering you accept our Terms & Conditions and Privacy Policy. Your data will be security encrypted with TLS",
              style: bodyTextRegular,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 36.h),
            AppButton(text: "Continue", onTap: () {
              activeStep.value = 1;
            }),
            SizedBox(height: 25.h,)
          ],
        ),
      ),
    );
  }
}

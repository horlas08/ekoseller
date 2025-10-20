import 'package:dev_utils/extensions/context_extensions.dart';
import 'package:easy_stepper/easy_stepper.dart';
import 'package:ekoseller/core/constant/app_color.dart';
import 'package:ekoseller/core/themes/styles/styles.dart';
import 'package:ekoseller/screen/auth/register/steps/account_type.dart';
import 'package:ekoseller/screen/auth/register/steps/create_password.dart';
import 'package:ekoseller/screen/auth/register/steps/otp.dart';
import 'package:ekoseller/screen/auth/register/steps/personal_information.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wizard_stepper/wizard_stepper.dart';

import '../../user/seller/steps/create_password.dart';

class RegisterScreen extends HookWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final activeStep = useState(0);
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(
              height: 50,
              child: EasyStepper(
                activeStep: activeStep.value,

                activeStepTextColor: Colors.black87,
                finishedStepTextColor: Colors.black87,
                internalPadding: 0,
                showLoadingAnimation: false,
                stepRadius: 11,

                showStepBorder: false,
                lineStyle: LineStyle(
                  lineLength: 70,
                  lineSpace: 300,
                  lineWidth: 2,
                  unreachedLineColor: Colors.grey,

                  lineType: LineType.normal,
                  defaultLineColor: Colors.grey,
                  finishedLineColor: AppColor.primaryColor,
                ),

                steps: [
                  EasyStep(
                    customStep: Container(
                      alignment: Alignment.center,

                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: activeStep.value == 0
                            ? Border.fromBorderSide(BorderSide.none)
                            : BoxBorder.all(
                                color: context.primaryColor,
                                width: 2,
                              ),
                        color: activeStep.value >= 0
                            ? context.primaryColor
                            : Colors.transparent,
                      ),

                      height: 22,
                      width: 22,
                      child: FittedBox(
                        child: Text(
                          "1",
                          style: headingBold.copyWith(
                            fontSize: 16.sp,
                            height: 1,
                            color: activeStep.value >= 0
                                ? Colors.white
                                : Colors.black,
                          ),
                          textAlign: TextAlign.center,
                          textHeightBehavior: TextHeightBehavior(
                            applyHeightToFirstAscent: false,
                            applyHeightToLastDescent: false,
                          ),
                        ),
                      ),
                    ),
                  ),
                  EasyStep(
                    customStep: Container(
                      alignment: Alignment.center,

                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: activeStep.value == 1
                            ? Border.fromBorderSide(BorderSide.none)
                            : BoxBorder.all(
                                color: context.primaryColor,
                                width: 2,
                              ),
                        color: activeStep.value >= 1
                            ? context.primaryColor
                            : Colors.transparent,
                      ),

                      height: 22,
                      width: 22,
                      child: FittedBox(
                        child: Text(
                          "2",
                          style: headingBold.copyWith(
                            fontSize: 16.sp,
                            height: 1,
                            color: activeStep.value >= 1
                                ? Colors.white
                                : Colors.black,
                          ),
                          textAlign: TextAlign.center,
                          textHeightBehavior: TextHeightBehavior(
                            applyHeightToFirstAscent: false,
                            applyHeightToLastDescent: false,
                          ),
                        ),
                      ),
                    ),
                  ),
                  EasyStep(
                    customStep: Container(
                      alignment: Alignment.center,

                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: activeStep.value == 2
                            ? Border.fromBorderSide(BorderSide.none)
                            : BoxBorder.all(
                                color: context.primaryColor,
                                width: 2,
                              ),
                        color: activeStep.value >= 2
                            ? context.primaryColor
                            : Colors.transparent,
                      ),

                      height: 22,
                      width: 22,
                      child: FittedBox(
                        child: Text(
                          "3",
                          style: headingBold.copyWith(
                            fontSize: 16.sp,
                            color: activeStep.value == 2
                                ? Colors.white
                                : Colors.black,
                          ),
                          textAlign: TextAlign.center,
                          textHeightBehavior: TextHeightBehavior(
                            applyHeightToFirstAscent: false,
                            applyHeightToLastDescent: false,
                          ),
                        ),
                      ),
                    ),

                  ),
                ],
                onStepReached: (index) {},
              ),
            ),
            if (activeStep.value == 0) Expanded(child: AccountType(activeStep: activeStep,)),
            if (activeStep.value == 1) Expanded(child: PersonalInformation(activeStep: activeStep)),
            if (activeStep.value == 2) Expanded(child: AuthOtpScreen(activeStep: activeStep)),
            if (activeStep.value == 3) Expanded(child: CreateAuthPasswordScreen(),),
          ],
        ),
      ),
    );
  }
}

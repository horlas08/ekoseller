import 'dart:async';

import 'package:dev_utils/extensions/context_extensions.dart';
import 'package:ekoseller/core/constant/app_color.dart';
import 'package:ekoseller/core/constant/svg_path.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:wizard_stepper/wizard_stepper.dart';

import '../../../../core/components/app_button.dart';
import '../../../../core/themes/styles/styles.dart';

class ResetOtpScreen extends HookWidget {
  final ValueNotifier<int> activeStep;
  const ResetOtpScreen( {super.key, required this.activeStep});

  @override
  Widget build(BuildContext context) {
    StreamController<ErrorAnimationType>? errorController;

    useEffect(() {
      errorController = StreamController<ErrorAnimationType>();
    }, []);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 12),
      child: Column(
        children: [
          Text(
            "Please enter the code",
            style: headingBold.copyWith(fontSize: 32.sp),
          ),
          SizedBox(height: 7.5.h),
          Text("We sent email to tomashuk.dima.1992@gmail.com"),
          SizedBox(height: 33.5.h),
          SvgPicture.asset(emailSvg, fit: BoxFit.scaleDown),
          SizedBox(height: 24),
          PinCodeTextField(
            appContext: context,
            pastedTextStyle: TextStyle(
              color: Colors.green.shade600,
              fontWeight: FontWeight.bold,
            ),
            length: 6,
            obscureText: false,
            obscuringCharacter: '*',
            blinkWhenObscuring: true,

            animationType: AnimationType.fade,

            pinTheme: PinTheme(
              shape: PinCodeFieldShape.box,
              activeColor: context.primaryColor,
              inactiveColor: context.primaryColor,
              errorBorderColor: AppColor.primaryColor,
              selectedColor: context.primaryColor,
              inactiveFillColor: Colors.transparent,
              inactiveBorderWidth: 1,
              borderWidth: 1,
              borderRadius: BorderRadius.circular(5),
              fieldHeight: 48,
              fieldWidth: 48,
              activeFillColor: Colors.white,
            ),
            cursorColor: Colors.black,
            animationDuration: const Duration(milliseconds: 300),

            errorAnimationController: errorController,
            controller: TextEditingController(),
            keyboardType: TextInputType.number,

            onCompleted: (v) {
              debugPrint("Completed");
            },
            // onTap: () {
            //   print("Pressed");
            // },
            onChanged: (value) {
              debugPrint(value);
            },
            beforeTextPaste: (text) {
              debugPrint("Allowing to paste $text");
              //if you return true then it will show the paste confirmation dialog. Otherwise if false, then nothing will happen.
              //but you can show anything you want here, like your pop up saying wrong paste format or etc
              return true;
            },
          ),
          SizedBox(height: 24),
          Text.rich(
            TextSpan(
              text: "Didn't get a mail? ",
              children: [
                WidgetSpan(
                  alignment: PlaceholderAlignment.middle,
                  child: TextButton(
                    child: Text("Send again"),
                    onPressed: () {},
                  ),
                ),
              ],
            ),
          ),
          Spacer(),
          AppButton(text: "Continue", onTap: () {
            activeStep.value = 2;
          },)
        ],
      ),
    );
  }
}

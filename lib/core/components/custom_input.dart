import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:phone_form_field/phone_form_field.dart';
import 'package:remixicon/remixicon.dart';

import '../constant/app_color.dart';

class CustomInput extends HookWidget {
  final String? hintText;
  final void Function(String)? onChanged;
  final dynamic Function(PhoneNumber)? onPhoneChanged;
  final TextEditingController? controller;
  final PhoneController? phoneController;
  final FocusNode? focusNode;
  final FocusNode? nextFocus;
  final String? Function(String?)? validator;
  final TextInputType? textInputType;
  final Color? fillColor;
  final bool? filled;
  final double? spaceDistance;
  final TextStyle? hintStyle;
  final bool isEnable;
  final String phoneErrorText;
  final bool isPassword;
  final bool isShowSuffixIcon;
  final bool isIcon;
  final int? maxLength;
  final int? maxLine;

  final VoidCallback? onSuffixTap;
  final bool isSearch;
  final bool isPhone;
  final Widget? prefixIcon;
  final Widget? prefix;
  final Widget? suffixIcon;
  final bool isCountryPicker;
  final InputDecoration? inputDecoration;
  final EdgeInsetsGeometry? contentPadding;
  final BorderRadius? borderRadius;
  final InputBorder? border;
  final TextInputAction inputAction;
  final bool needOutlineBorder;
  final bool needLabel;
  final bool readOnly;
  final bool showCursor;
  final bool autofocus;
  final bool needRequiredSign;
  final String labelText;

  const CustomInput({
    super.key,
    this.readOnly = false,
    this.filled = false,
    this.fillColor,
    this.hintStyle,
    this.onChanged,
    this.hintText,
    required this.labelText,
    this.controller,
    this.contentPadding,
    this.phoneController,
    this.inputDecoration,
    this.focusNode,
    this.nextFocus,
    this.validator,
    this.onPhoneChanged,
    this.phoneErrorText = "Phone Number Is Required",
    this.textInputType,
    this.isEnable = true,
    this.isPassword = false,
    this.prefixIcon,
    this.borderRadius,
    this.border,
    this.prefix,
    this.suffixIcon,
    this.spaceDistance,
    this.isPhone = false,
    this.isShowSuffixIcon = false,
    this.isIcon = false,
    this.onSuffixTap,
    this.isSearch = false,
    this.isCountryPicker = false,
    this.inputAction = TextInputAction.next,
    this.needOutlineBorder = false,
    this.needLabel = true,
    this.needRequiredSign = false,
    this.showCursor = false,
    this.autofocus = false,
    this.maxLength,
    this.maxLine = 1,
  });

  @override
  Widget build(BuildContext context) {
    final showIcon = useState(false);
    return Wrap(
      children: [
        Text(
          labelText,
          style: TextStyle(
            color: AppColor.black,
            fontWeight: FontWeight.w700,
            fontSize: 15.sp,
            height: 1.4,
          ),
        ),
        SizedBox(height: 15.5),
        if (isPhone)
          PhoneFormField(
            onTapOutside: (v) => FocusManager.instance.primaryFocus?.unfocus(),
            enableSuggestions: true,
            // initialValue:
            //     const PhoneNumber(nsn: '', isoCode: IsoCode.NG),
            controller: phoneController,
            validator: PhoneValidator.compose([
              PhoneValidator.required(context, errorText: phoneErrorText),
              PhoneValidator.validMobile(context),
            ]),
            onChanged: onPhoneChanged,
            enabled: true,

            isCountrySelectionEnabled: false,
            decoration:inputDecoration?? InputDecoration(
              border: border ?? OutlineInputBorder(
                borderSide: BorderSide(color: AppColor.grey40, width: 0.94),
                borderRadius: borderRadius??BorderRadius.circular(3.76),
              ),
              // hintText: hintText,
              errorBorder: OutlineInputBorder(
                borderSide: BorderSide(color: AppColor.danger, width: 1),
              ),
              suffixIcon: suffixIcon,
              prefixIcon: prefixIcon,
              focusedErrorBorder: OutlineInputBorder(
                borderSide: BorderSide(color: AppColor.danger, width: 1),
              ),
              isDense: true,
              isCollapsed: true,
              contentPadding: contentPadding?? EdgeInsets.symmetric(
                vertical: 14,
                horizontal: 14,
              ),
            ),
            countryButtonStyle: const CountryButtonStyle(
              showDialCode: false,
              showIsoCode: false,
              showFlag: false,

              showDropdownIcon: false,

              // flagSize: 14,
              textStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.normal),
            ),
          )
        else
          TextFormField(
            readOnly: readOnly,
            textAlign: TextAlign.left,
            controller: controller,
            inputFormatters: [LengthLimitingTextInputFormatter(maxLength)],
            autofocus: autofocus,
            maxLines: maxLine,
            showCursor: showCursor,
            textInputAction: inputAction,
            enabled: isEnable,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            decoration: inputDecoration?? InputDecoration(
              // isDense: true,
              prefixIcon: prefixIcon,
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: AppColor.grey40, width: 0.94),
                borderRadius: BorderRadius.circular(3.76),
              ),
              border: border?? OutlineInputBorder(
                borderSide: BorderSide(color: AppColor.grey40, width: 0.94),
                borderRadius:borderRadius?? BorderRadius.circular(3.76),
              ),
              prefix: prefix,
              hintText: isPassword ? 'Password must be 8 or above' : hintText,
              fillColor: fillColor,
              filled: filled,
              hintStyle:
                  hintStyle ??
                  TextStyle(color: AppColor.grey60, fontSize: 15.02.sp),
              suffixIcon: isPassword
                  ? suffixIcon ??
                        IconButton(
                          onPressed: () {
                            showIcon.value = !showIcon.value;
                          },
                          icon: Icon(
                            showIcon.value
                                ? Remix.eye_off_line
                                : Remix.eye_line,
                          ),
                        )
                  : suffixIcon,
              isCollapsed: false,
              // errorText: '',
              contentPadding: contentPadding?? EdgeInsets.symmetric(
                vertical: 16.73.h,
                horizontal: 15.w,
              ),
            ),
            onTapOutside: (event) {
              FocusManager.instance.primaryFocus?.unfocus();
            },
            focusNode: focusNode,
            validator: validator,
            keyboardType: textInputType,
            obscureText: isPassword && showIcon.value ? true : false,
            onFieldSubmitted: (text) => nextFocus != null
                ? FocusScope.of(context).requestFocus(nextFocus)
                : null,
            onChanged: onChanged != null ? (text) => onChanged!(text) : null,
          ),
        Container(height: spaceDistance?? 15.h),
      ],
    );
  }
}

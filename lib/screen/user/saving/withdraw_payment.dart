import 'package:dev_utils/extensions/context_extensions.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:ekoseller/core/components/app_button.dart';
import 'package:ekoseller/core/constant/image_path.dart';
import 'package:flutter/material.dart';
import 'package:flutter_formik/flutter_formik.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:form_validator/form_validator.dart';
import 'package:go_router/go_router.dart';

import '../../../core/components/custom_input.dart';
import '../../../core/constant/app_color.dart';
import '../../../core/constant/route.constant.dart';
import '../../../core/themes/styles/styles.dart';

class WithdrawPayment extends StatelessWidget {
  const WithdrawPayment({super.key});

  Future<void> _pickDate(BuildContext context, setter) async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: DateTime(now.year - 5),
      lastDate: DateTime(now.year + 5),
    );
    if (picked != null) {
      final text =
          "${picked.month.toString().padLeft(2, '0')}/"
          "${picked.day.toString().padLeft(2, '0')}/"
          "${picked.year}";
      setter(text);
    }
  }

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
                  Text(
                    "Withdarwal  Method",
                    style: headingBold.copyWith(fontSize: 20),
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    SizedBox(height: 38),
                    Image.asset(
                      withdrawMethodImage,
                      fit: BoxFit.cover,
                      width: context.width * 0.9,
                    ),
                    SizedBox(height: 13),

                    Formik(
                      initialValues: {
                        'name': '',
                        'amount': '',
                        'reason': '',
                        'startDate': '',
                        'endDate': '',
                      },
                      validationSchema: {
                        'name': ValidationBuilder().required(),
                        'amount': ValidationBuilder().required(),
                        'startDate': ValidationBuilder().required(
                          "Start date required",
                        ),
                        'endDate': ValidationBuilder().required(
                          "End date required",
                        ),
                      },
                      onSubmit: (values, errors) {
                        if (errors.isNotEmpty) {
                          // Show error – maybe via SnackBar
                          final firstErr = errors.values.first;
                          ScaffoldMessenger.of(
                            context,
                          ).showSnackBar(SnackBar(content: Text(firstErr)));
                        } else {
                          // All good — process values
                          debugPrint("Pocket Name: ${values['name']}");
                          debugPrint("Amount: ${values['amount']}");
                          debugPrint("Reason: ${values['reason']}");
                          debugPrint("Start Date: ${values['startDate']}");
                          debugPrint("End Date: ${values['endDate']}");
                        }
                      },
                      child:
                          (
                            values,
                            isValid,
                            handleSubmit,
                            handleReset,
                            handleChange,
                            errors,
                          ) {
                            return SingleChildScrollView(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Select Bank",
                                    style: TextStyle(
                                      color: AppColor.black,
                                      fontWeight: FontWeight.w700,
                                      fontSize: 15.sp,
                                      height: 1.4,
                                    ),
                                    textAlign: TextAlign.start,
                                  ),
                                  DropdownSearch<String>(
                                    items: (filter, loadProps) => ['Union Bank'],
                                    // we rely on Formik state
                                    onChanged: (val) {
                                      handleChange('name', val);
                                    },
                                    selectedItem: "Union Bank",
                                    decoratorProps: DropDownDecoratorProps(decoration: InputDecoration(

                                      border: OutlineInputBorder(
                                        borderSide: BorderSide(
                                          color: Color(0xFFD5D5D5),
                                          width: 1,
                                        ),
                                        borderRadius: BorderRadius.circular(4),

                                      ),
                                      contentPadding: EdgeInsets.symmetric(
                                        horizontal: 16,
                                        vertical: 14,
                                      ),
                                      hintText: ""
                                    )),

                                    validator: (v) {
                                      return errors['name'];
                                    },
                                  ),
                                  SizedBox(height: 20,),
                                  CustomInput(
                                    labelText: "Account Number",
                                    hintText: "0000 0000 0000 0000",
                                    textInputType: TextInputType.number,
                                    onChanged: (val) {
                                      handleChange('amount', val);
                                    },
                                    borderRadius: BorderRadius.circular(4),
                                    border: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: Color(0xFFD5D5D5),
                                        width: 1,
                                      ),
                                    ),
                                    contentPadding: EdgeInsets.symmetric(
                                      horizontal: 16,
                                      vertical: 14,
                                    ),
                                    validator: (v) {
                                      return errors['amount'];
                                    },
                                  ),

                                  CustomInput(
                                    labelText: "Account Name",
                                    hintText: "",
                                    borderRadius: BorderRadius.circular(4),
                                    border: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: Color(0xFFD5D5D5),
                                        width: 1,
                                      ),
                                    ),
                                    contentPadding: EdgeInsets.symmetric(
                                      horizontal: 16,
                                      vertical: 14,
                                    ),
                                  ),
                                  CustomInput(
                                    labelText: "Enter Amount",
                                    hintText: "",
                                    borderRadius: BorderRadius.circular(4),
                                    border: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: Color(0xFFD5D5D5),
                                        width: 1,
                                      ),
                                    ),
                                    contentPadding: EdgeInsets.symmetric(
                                      horizontal: 16,
                                      vertical: 14,
                                    ),
                                  ),

                                  const SizedBox(height: 24),

                                  Divider(),
                                  SizedBox(height: 28),
                                  AppButton(
                                    text: "Continue",
                                    onTap: () {
                                      context.pushNamed(
                                        UserRoute.paymentSuccessful,
                                        extra: {
                                          'title': "Withdraw Successful!",
                                          'description':
                                              "You’ve successfully withdraw funds from you Savings Pocket On Ekosellers",
                                        },
                                      );
                                    },
                                  ),
                                ],
                              ),
                            );
                          },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

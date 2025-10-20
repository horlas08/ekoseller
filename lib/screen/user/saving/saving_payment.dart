import 'package:dev_utils/extensions/context_extensions.dart';
import 'package:ekoseller/core/components/app_button.dart';
import 'package:ekoseller/core/constant/image_path.dart';
import 'package:flutter/material.dart';
import 'package:flutter_formik/flutter_formik.dart';
import 'package:form_validator/form_validator.dart';
import 'package:go_router/go_router.dart';

import '../../../core/components/custom_input.dart';
import '../../../core/constant/route.constant.dart';
import '../../../core/themes/styles/styles.dart';

class SavingPayment extends StatelessWidget {
  const SavingPayment({super.key});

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
                    "Payment Method",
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
                      paymentMethodImage,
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
                                children: [
                                  CustomInput(
                                    labelText: "Name on card",
                                    hintText: "",
                                    controller: null,
                                    // we rely on Formik state
                                    onChanged: (val) {
                                      handleChange('name', val);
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
                                      return errors['name'];
                                    },
                                  ),

                                  CustomInput(
                                    labelText: "Card number",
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



                                  Row(
                                    children: [
                                      Expanded(
                                        child: CustomInput(
                                          labelText: "Card Expiration",
                                          readOnly: true,
                                          hintText: "11/2024",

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
                                          onSuffixTap: () {
                                            _pickDate(context, (picked) {
                                              handleChange('startDate', picked);
                                            });
                                          },
                                          validator: (v) {
                                            return errors['startDate'];
                                          },
                                        ),
                                      ),
                                      SizedBox(width: 8,),
                                      Expanded(
                                        child: CustomInput(
                                          labelText: "CV",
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
                                          onChanged: (val) {
                                            handleChange('reason', val);
                                          },
                                          // optional: no validation
                                        ),
                                      ),
                                    ],
                                  ),

                                  CustomInput(
                                    labelText: "Card Security Code",
                                    hintText: "Code",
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
                                    suffixIcon: const Icon(Icons.help_outline,color: Color(0xFFD5D5D5),),
                                  ),

                                  const SizedBox(height: 24),

                                  Divider(),
                                  SizedBox(height: 28,),
                                  AppButton(text: "Pay", onTap: () {
                                    context.goNamed(UserRoute.paymentSuccessful, extra: {
                                      'title': "Payment Successful!",
                                      'description': "Your Savings account has been created. Begin growing your savings now!"
                                    });
                                  }),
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

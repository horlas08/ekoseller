import 'package:dev_utils/extensions/context_extensions.dart';
import 'package:ekoseller/core/components/app_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_formik/flutter_formik.dart';
import 'package:form_validator/form_validator.dart';
import 'package:go_router/go_router.dart';

import '../../../core/components/custom_input.dart';
import '../../../core/constant/route.constant.dart';
import '../../../core/themes/styles/styles.dart';

class AddSaving extends StatelessWidget {
  const AddSaving({super.key});

  Future<void> _pickDate(
      BuildContext context,
       setter,
      ) async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: DateTime(now.year - 5),
      lastDate: DateTime(now.year + 5),
    );
    if (picked != null) {
      final text = "${picked.month.toString().padLeft(2, '0')}/"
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
                    onTap: () => context.canPop()? context.pop(): null,
                    child: Icon(Icons.arrow_back, size: 24,),
                  ),
                  SizedBox(width: 16,),
                  Text("Saving", style: headingBold.copyWith(fontSize: 20)),


                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    SizedBox(height: 38,),

                    Text("Reach your finance goals with ease", style: headingBold.copyWith(fontSize: 23),),

                    SizedBox(height: 23,),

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
                        'startDate': ValidationBuilder().required("Start date required"),
                        'endDate': ValidationBuilder().required("End date required"),
                      },
                      onSubmit: (values, errors) {
                        if (errors.isNotEmpty) {
                          // Show error – maybe via SnackBar
                          final firstErr = errors.values.first;
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(firstErr)),
                          );
                        } else {
                          // All good — process values
                          debugPrint("Pocket Name: ${values['name']}");
                          debugPrint("Amount: ${values['amount']}");
                          debugPrint("Reason: ${values['reason']}");
                          debugPrint("Start Date: ${values['startDate']}");
                          debugPrint("End Date: ${values['endDate']}");
                        }
                      },
                      child: (values, isValid, handleSubmit, handleReset, handleChange, errors) {
                        return SingleChildScrollView(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            children: [
                              CustomInput(
                                borderRadius: BorderRadius.circular(7.5),
                                labelText: "Enter pocket name",
                                controller: null, // we rely on Formik state
                                onChanged: (val) {
                                  handleChange('name', val);
                                },
                                validator: (v) {
                                  return errors['name'];
                                },
                              ),

                              CustomInput(
                                labelText: "Amount to Save",
                                hintText: "NGN",
                                borderRadius: BorderRadius.circular(7.5),

                                textInputType: TextInputType.number,
                                onChanged: (val) {
                                  handleChange('amount', val);
                                },
                                validator: (v) {
                                  return errors['amount'];
                                },

                              ),

                              CustomInput(
                                labelText: "Add Reason for this Saving? (optional)",
                                hintText: "",
                                borderRadius: BorderRadius.circular(7.5),

                                onChanged: (val) {
                                  handleChange('reason', val);
                                },
                                // optional: no validation
                              ),

                              CustomInput(
                                labelText: "Start Date",
                                readOnly: true,
                                hintText: "MM/DD/YYYY",
                                borderRadius: BorderRadius.circular(7.5),

                                suffixIcon: const Icon(Icons.arrow_forward_ios),
                                onSuffixTap: () {
                                  _pickDate(context, (picked) {
                                    handleChange('startDate', picked);
                                  });
                                },
                                validator: (v) {
                                  return errors['startDate'];
                                },
                              ),

                              CustomInput(
                                labelText: "End Date",
                                readOnly: true,
                                hintText: "MM/DD/YYYY",
                                borderRadius: BorderRadius.circular(7.5),

                                suffixIcon: const Icon(Icons.arrow_forward_ios),
                                onSuffixTap: () {
                                  _pickDate(context, (picked) {
                                    handleChange('endDate', picked);
                                  });
                                },
                                validator: (v) {
                                  return errors['endDate'];
                                },
                              ),

                              const SizedBox(height: 24),
                              AppButton(text: "Continue", onTap: () {
                                context.pushNamed(UserRoute.savingPayment);
                              },)
                            ],
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            )

          ],
        ),
      ),
    );
  }
}

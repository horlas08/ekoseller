import 'package:dev_utils/extensions/context_extensions.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:ekoseller/core/components/app_button.dart';
import 'package:ekoseller/core/components/custom_input.dart';
import 'package:ekoseller/core/constant/app_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:touchable_opacity/touchable_opacity.dart';

import '../../../core/constant/route.constant.dart';
import '../../../core/constant/svg_path.dart';
import '../../../core/themes/styles/styles.dart';

class AddAddress extends HookWidget {
  const AddAddress({super.key});

  @override
  Widget build(BuildContext context) {
    final selectedLabel = useState(0);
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
                    "Add Location",
                    style: headingBold.copyWith(fontSize: 20),
                  ),
                ],
              ),
            ),
            SizedBox(height: 28),
            Text(
              "Select Dlivery option",
              style: headingBold.copyWith(fontSize: 20),
            ),
            Container(
              margin: EdgeInsets.symmetric(vertical: 26.h, horizontal: 19),
              child: Column(
                children: [
                  Row(
                    children: [
                      Checkbox(value: false, onChanged: (value) {}),
                      Text("Delivery to Me", style: subheadingBold),
                    ],
                  ),
                  SizedBox(height: 25),
                  Form(
                    child: Column(
                      children: [
                        CustomInput(
                          labelText: "ADDRESS",
                          hintText: "3235 Royal Ln. mesa, new jersy 34567",
                          prefixIcon: Icon(
                            Icons.location_on_outlined,
                            color: Colors.grey,
                          ),
                          filled: true,
                          spaceDistance: 25,
                          borderRadius: BorderRadius.circular(10),
                          border: null,
                          contentPadding: EdgeInsets.symmetric(
                            vertical: 15,
                            horizontal: 16,
                          ),
                          fillColor: Color(0xFFF0F5FA),
                        ),
                        CustomInput(
                          labelText: "PHONE NUMBER",
                          hintText: "070......",
                          prefixIcon: Icon(
                            Icons.wifi_calling_3_rounded,
                            color: Colors.grey,
                          ),
                          filled: true,
                          spaceDistance: 25,
                          borderRadius: BorderRadius.circular(10),
                          border: null,
                          textInputType: TextInputType.numberWithOptions(),
                          contentPadding: EdgeInsets.symmetric(
                            vertical: 15,
                            horizontal: 16,
                          ),
                          fillColor: Color(0xFFF0F5FA),
                        ),

                        Row(
                          children: [
                            Expanded(
                              child: CustomInput(
                                labelText: "STREET",
                                hintText: "hason nagar",
                                prefixIcon: Icon(
                                  Icons.wifi_calling_3_rounded,
                                  color: Colors.grey,
                                ),
                                filled: true,
                                spaceDistance: 25,
                                borderRadius: BorderRadius.circular(10),
                                border: null,
                                contentPadding: EdgeInsets.symmetric(
                                  vertical: 15,
                                  horizontal: 16,
                                ),
                                fillColor: Color(0xFFF0F5FA),
                              ),
                            ),

                            SizedBox(width: 16),

                            Expanded(
                              child: CustomInput(
                                labelText: "POST CODE",
                                hintText: "34567",
                                prefixIcon: Icon(
                                  Icons.wifi_calling_3_rounded,
                                  color: Colors.grey,
                                ),
                                filled: true,
                                spaceDistance: 25,
                                borderRadius: BorderRadius.circular(10),
                                border: null,
                                contentPadding: EdgeInsets.symmetric(
                                  vertical: 15,
                                  horizontal: 16,
                                ),
                                fillColor: Color(0xFFF0F5FA),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 25),

                        TouchableOpacity(
                          onTap: () {
                            showBottomSheet(
                              context: context,
                              builder: (context) {
                                return Container(
                                  padding: EdgeInsets.symmetric(
                                    vertical: 37,
                                    horizontal: 22,
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Select the delivery",
                                        style: subheadingBold.copyWith(
                                          fontSize: 15,
                                        ),
                                      ),
                                      SizedBox(height: 16),
                                      Container(
                                        padding: EdgeInsets.symmetric(
                                          vertical: 15,
                                          horizontal: 17,
                                        ),
                                        decoration: BoxDecoration(
                                          color: AppColor.lightBlue,
                                          borderRadius: BorderRadius.circular(
                                            15,
                                          ),
                                        ),

                                        child: Row(
                                          crossAxisAlignment: CrossAxisAlignment.center,
                                          children: [
                                            Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  "Regular",
                                                  style: headingBold.copyWith(
                                                    fontSize: 20,
                                                  ),
                                                ),
                                                Text("2 - 4 days deilvery"),
                                              ],
                                            ),

                                            Spacer(),
                                            Text(
                                              "₦140,000",
                                              style: subheadingRegular.copyWith(
                                                fontFamily: 'Arial',
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(height: 25),
                                    ],
                                  ),
                                );
                              },
                            );
                          },
                          child: CustomInput(
                            readOnly: true,

                            labelText: "Select the delivery",
                            hintText: "1 -3 days deilvery",
                            suffixIcon: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text("₦140,000"),
                                Icon(
                                  Icons.keyboard_arrow_down_outlined,
                                  color: Colors.grey,
                                ),
                              ],
                            ),
                            filled: true,
                            spaceDistance: 25,
                            borderRadius: BorderRadius.circular(10),
                            border: null,
                            contentPadding: EdgeInsets.symmetric(
                              vertical: 15,
                              horizontal: 16,
                            ),
                            fillColor: Color(0xFFF0F5FA),
                          ),
                        ),
                        SizedBox(height: 25),
                        Text("Label as"),
                        SizedBox(height: 12),

                        Row(
                          children: [
                            TouchableOpacity(
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  vertical: 14,
                                  horizontal: 27,
                                ),
                                decoration: BoxDecoration(
                                  color: selectedLabel.value == 0
                                      ? context.primaryColor
                                      : Color(0xFFF0F5FA),
                                  borderRadius: BorderRadius.circular(22),
                                ),
                                child: Text(
                                  "Home",
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                              onTap: () {
                                selectedLabel.value = 0;
                              },
                            ),

                            TouchableOpacity(
                              onTap: () {
                                selectedLabel.value = 1;
                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  vertical: 14,
                                  horizontal: 27,
                                ),
                                decoration: BoxDecoration(
                                  color: selectedLabel.value == 1
                                      ? context.primaryColor
                                      : Color(0xFFF0F5FA),
                                  borderRadius: BorderRadius.circular(22),
                                ),
                                child: Text(
                                  "Work",
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                            ),

                            TouchableOpacity(
                              onTap: () {
                                selectedLabel.value = 2;
                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  vertical: 14,
                                  horizontal: 27,
                                ),
                                decoration: BoxDecoration(
                                  color: selectedLabel.value == 2
                                      ? context.primaryColor
                                      : Color(0xFFF0F5FA),
                                  borderRadius: BorderRadius.circular(22),
                                ),
                                child: Text(
                                  "Others",
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 12),
                        Row(
                          children: [
                            Checkbox(value: false, onChanged: (value) {}),
                            Text(
                              "Pickup from a Store",
                              style: subheadingBold.copyWith(
                                fontSize: 17,
                                height: 1.5,
                              ),
                            ),
                          ],
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(
                            vertical: 8,
                            horizontal: 18,
                          ),
                          child: Column(
                            children: [
                              Text(
                                "Select a Pickup location in your Area from our 3 locations offices",
                              ),
                              SizedBox(height: 16),
                              AppButton(
                                text: "Select pickup location",
                                onTap: () {},
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 18),
                        AppButton(text: "Next", onTap: () {
                          context.pushNamed(UserRoute.paymentSuccessful, extra: {
                            'title': "Payment Successful!",
                            "description": "Your payment has been received, and your order is now being processed. You'll receive a confirmation email soon with more details. \n Thank you for choosing our app! If you have any questions or need assistance, feel free to reach out to our support team"
                          });
                        }),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

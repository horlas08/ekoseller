import 'package:dev_utils/extensions/context_extensions.dart';
import 'package:ekoseller/core/constant/image_path.dart';
import 'package:ekoseller/core/constant/route.constant.dart';
import 'package:ekoseller/core/helper/helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../core/themes/styles/styles.dart';

class Saving extends StatelessWidget {
  const Saving({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 17),
              child: Row(
                children: [
                  Text("Saving", style: headingBold.copyWith(fontSize: 20)),
                  Spacer(),
                  GestureDetector(
                    onTap: () => context.goNamed(UserRoute.addSaving),
                    child: Text(
                      "Add",
                      style: headingBold.copyWith(
                        fontSize: 20,
                        color: context.primaryColor,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(23.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Your Pockets",
                      style: headingBold.copyWith(fontSize: 17),
                    ),
                    SizedBox(height: 18),
                    Container(
                      padding: EdgeInsets.symmetric(
                        vertical: 10,
                        horizontal: 16,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: context.primaryColor,
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Text(
                                "Name",
                                style: headingBold.copyWith(
                                  color: Colors.white,
                                  fontSize: 17,
                                  height: 30 / 17,
                                ),
                              ),
                              Spacer(),
                              Text(
                                "My plan pocket",
                                style: headingBold.copyWith(
                                  color: Colors.white,
                                  fontSize: 14,
                                  height: 30 / 14,
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Text(
                                "Amount",
                                style: headingBold.copyWith(
                                  color: Colors.white,
                                  fontSize: 17,
                                  height: 30 / 17,
                                ),
                              ),
                              Spacer(),
                              Text(
                                "NGN 35,000.00",
                                style: headingBold.copyWith(
                                  color: Colors.white,
                                  fontSize: 14,
                                  height: 30 / 14,
                                ),
                              ),
                            ],
                          ),
                          TextButton(
                            child: Text("View pocket", style:  headingBold.copyWith(
                              color: Color(0xFFFFF10A),
                              fontSize: 14,
                              height: 30 / 14,
                            ),),
                            onPressed: () {},
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 34,),
                    GestureDetector(
                      onTap: () {
                        context.pushNamed(UserRoute.addSaving);
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          CircleAvatar(child: Icon(Icons.add, color: Colors.white, size: 18,), backgroundColor: context.primaryColor, radius: 12,),
                          SizedBox(width: 18,),
                          Text("Add Pocket",  style: headingBold.copyWith(
                            fontSize: 17,height: 30/17
                          ),)
                        ],
                      ),
                    ),
                    SizedBox(height: 64.h,),
                    Text("Recent Transactions",  style: headingBold.copyWith(
                      fontSize: 20,

                    ),),
                    SizedBox(
                      height: 52,
                    ),

                    Center(child: Image.asset(sunsetImage,)),
                    Center(child: Text("Your currently do not have any transactions", style: subheadingRegular, textAlign: TextAlign.center,))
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

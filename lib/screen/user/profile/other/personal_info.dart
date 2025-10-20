import 'package:dev_utils/extensions/context_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:touchable_opacity/touchable_opacity.dart';

import '../../../../core/constant/app_color.dart';
import '../../../../core/constant/image_path.dart';
import '../../../../core/constant/route.constant.dart';
import '../../../../core/themes/styles/styles.dart';

class PersonalInfo extends StatelessWidget {
  const PersonalInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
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
                        "Profile",
                        style: headingBold.copyWith(fontSize: 20),
                      ),
                      Spacer(),
                      TouchableOpacity(
                        onTap: () => context.pushNamed(UserRoute.editProfile),
                        child: Text(
                          "Edit",
                          style: subheadingBold.copyWith(
                            color: context.primaryColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),
                Row(
                  children: [
                    Container(
                      height: 100,
                      width: 100,

                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: context.primaryColor,
                      ),
                      child: ClipRRect(
                        child: Image.asset(men2Image, fit: BoxFit.cover),
                        clipBehavior: Clip.hardEdge,
                        borderRadius: BorderRadius.circular(100),
                      ),
                    ),
                    SizedBox(width: 32),
                    Column(
                      children: [
                        Text("Vishal Khadok", style: subheadingBold),
                        SizedBox(height: 8),
                        Text("Joined 2024"),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 36),
                Container(
                  padding: EdgeInsets.symmetric(vertical: 30, horizontal: 20),
                  decoration: BoxDecoration(
                    color: AppColor.lightBlue,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            backgroundColor: Colors.white,
                            child: Image.asset(
                              personalInfoImage,
                              fit: BoxFit.scaleDown,
                            ),
                          ),
                          SizedBox(width: 16),

                          Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Full Name"),
                              Text(
                                "Vishal Khadok",
                                style: TextStyle(color: Colors.grey),
                              ),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(height: 16),
                      Row(
                        children: [
                          CircleAvatar(
                            backgroundColor: Colors.white,
                            child: Icon(
                              Icons.mail_outline,
                              color: Color(0xFF413DFB),
                            ),
                          ),
                          SizedBox(width: 16),

                          Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Email"),
                              Text(
                                "hello@halallab.co",
                                style: TextStyle(color: Colors.grey),
                              ),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(height: 16),
                      Row(
                        children: [
                          CircleAvatar(
                            backgroundColor: Colors.white,
                            child: Icon(Icons.call, color: Color(0xFF369BFF),),
                          ),
                          SizedBox(width: 16),

                          Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Phone Number"),
                              Text(
                                "408-841-0926",
                                style: TextStyle(color: Colors.grey),
                              ),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(height: 16),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

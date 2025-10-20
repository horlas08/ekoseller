import 'package:dev_utils/extensions/context_extensions.dart';
import 'package:ekoseller/core/constant/app_color.dart';
import 'package:ekoseller/core/constant/image_path.dart';
import 'package:ekoseller/core/constant/route.constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:touchable_opacity/touchable_opacity.dart';

import '../../../core/themes/styles/styles.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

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
                      // GestureDetector(
                      //   onTap: () => context.canPop() ? context.pop() : null,
                      //   child: Icon(Icons.arrow_back, size: 24),
                      // ),
                      // SizedBox(width: 16),
                      Text("Profile", style: headingBold.copyWith(fontSize: 20)),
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
                    SizedBox(width: 32,),
                    Column(
                      children: [
                        Text("Vishal Khadok", style: subheadingBold),
                        SizedBox(height: 8),
                        Text("Joined 2024"),
                      ],
                    ),
          
                  ],
                ),
                SizedBox(height: 36,),
                Container(
                  padding: EdgeInsets.symmetric(
                    vertical: 30,
                    horizontal: 20
                  ),
                  decoration: BoxDecoration(
                    color: AppColor.lightBlue,
                    borderRadius: BorderRadius.circular(16)
                  ),
                  child: Column(
                    children: [
                      TouchableOpacity(
                        onTap: () {
                          context.pushNamed(UserRoute.personalInfo);
                        },
                        child: Row(
                          children: [
                            CircleAvatar(
                              backgroundColor: Colors.white,
                              child: Image.asset(personalInfoImage, fit: BoxFit.scaleDown,)
                            ),
                            SizedBox(width: 16,),
                            Text("Personal Info"),
                            Spacer(),
                            Icon(Icons.arrow_forward_ios)
                          ],
                        ),
                      ),
                      SizedBox(height: 16,),
                      TouchableOpacity(
                        onTap: () {
                          context.pushNamed(UserRoute.myAddress);
                        },
                        child: Row(
                          children: [
                            CircleAvatar(
                              backgroundColor: Colors.white,
                              child: Image.asset(addressImage, fit: BoxFit.scaleDown,)
                            ),
                            SizedBox(width: 16,),
                            Text("Address"),
                            Spacer(),
                            Icon(Icons.arrow_forward_ios)
                          ],
                        ),
                      )
                    ],
                  ),
                ),
                SizedBox(height: 22.h,),
                Container(
                  padding: EdgeInsets.symmetric(
                      vertical: 30,
                      horizontal: 20
                  ),
                  decoration: BoxDecoration(
                      color: AppColor.lightBlue,
                      borderRadius: BorderRadius.circular(16)
                  ),
                  child: Column(
                    children: [
                      TouchableOpacity(
                        onTap: () {
          
                        },
                        child: Row(
                          children: [
                            CircleAvatar(
                                backgroundColor: Colors.white,
                                child: Image.asset(reviewImage, fit: BoxFit.scaleDown,)
                            ),
                            SizedBox(width: 16,),
                            Text("User Reviews"),
                            Spacer(),
                            Icon(Icons.arrow_forward_ios)
                          ],
                        ),
                      ),
                      SizedBox(height: 16,),
                      TouchableOpacity(
                        onTap: () {
          
                        },
                        child: Row(
                          children: [
                            CircleAvatar(
                                backgroundColor: Colors.white,
                                child: Image.asset(settingImage, fit: BoxFit.scaleDown,)
                            ),
                            SizedBox(width: 16,),
                            Text("Settings"),
                            Spacer(),
                            Icon(Icons.arrow_forward_ios)
                          ],
                        ),
                      )
                    ],
                  ),
                ),
                SizedBox(height: 21,),
                Container(
                  padding: EdgeInsets.symmetric(
                      vertical: 30,
                      horizontal: 20
                  ),
                  decoration: BoxDecoration(
                      color: AppColor.lightBlue,
                      borderRadius: BorderRadius.circular(16)
                  ),
                  child: Column(
                    children: [
                      TouchableOpacity(
                        onTap: () {
                          context.goNamed(AuthRoute.login);
                        },
                        child: Row(
                          children: [
                            CircleAvatar(
                                backgroundColor: Colors.white,
                                child: Image.asset(logoutImage, fit: BoxFit.scaleDown,)
                            ),
                            SizedBox(width: 16,),
                            Text("Logout"),
                            Spacer(),
                            Icon(Icons.arrow_forward_ios)
                          ],
                        ),
                      ),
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

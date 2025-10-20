import 'package:dev_utils/extensions/context_extensions.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:touchable_opacity/touchable_opacity.dart';

import '../../../../core/components/custom_input.dart';
import '../../../../core/constant/image_path.dart';
import '../../../../core/themes/styles/styles.dart';

class EditProfile extends StatelessWidget {
  const EditProfile({super.key});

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
                    "Edit Profile",
                    style: headingBold.copyWith(fontSize: 20),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            Stack(
              children: [
                Positioned(
                  child: Container(
                    height: 130,
                    width: 130,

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
                ),
                Positioned(
                  child: TouchableOpacity(child: Image.asset(editIconImage), onTap: () {
                  },),
                  bottom: 0,
                  right: 0,

                ),

              ],
            ),
            SizedBox(height: 20),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 17),
              child: Column(
                children: [
                  CustomInput(
                    labelText: "First Name",
                    hintText: "",
                    controller: TextEditingController(text: "Qozeem "),
                    filled: true,
                    spaceDistance: 25,
                    border: OutlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    contentPadding: EdgeInsets.symmetric(
                      vertical: 15,
                      horizontal: 16,
                    ),
                    fillColor: Color(0xFFF0F5FA),
                  ),
                  CustomInput(
                    labelText: "Email",
                    hintText: "",
                    controller: TextEditingController(text: "Qozeemmonsurudeen@gmail.com "),
                    filled: true,
                    spaceDistance: 25,
                    border: OutlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: BorderRadius.circular(10),

                    ),
                    contentPadding: EdgeInsets.symmetric(
                      vertical: 15,
                      horizontal: 16,
                    ),
                    fillColor: Color(0xFFF0F5FA),
                  ),
                  CustomInput(
                    labelText: "Phone",
                    hintText: "",
                    controller: TextEditingController(text: "090149868993 "),
                    filled: true,
                    spaceDistance: 25,
                    border: OutlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: BorderRadius.circular(10),

                    ),
                    contentPadding: EdgeInsets.symmetric(
                      vertical: 15,
                      horizontal: 16,
                    ),
                    fillColor: Color(0xFFF0F5FA),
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

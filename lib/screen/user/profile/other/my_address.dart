import 'package:dev_utils/extensions/context_extensions.dart';
import 'package:ekoseller/core/components/custom_input.dart';
import 'package:ekoseller/core/constant/image_path.dart';
import 'package:ekoseller/core/constant/svg_path.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:touchable_opacity/touchable_opacity.dart';

import '../../../../core/themes/styles/styles.dart';

class MyAddress extends StatelessWidget {
  const MyAddress({super.key});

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
                    "My Address",
                    style: headingBold.copyWith(fontSize: 20),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
           Container(
             margin: EdgeInsets.symmetric(horizontal: 20),
             padding: EdgeInsets.symmetric(
               horizontal: 15,
               vertical: 16,
             ),

             decoration: BoxDecoration(
               color: Color(0xFFF0F5FA),
               borderRadius: BorderRadius.circular(16)

             ),
             child: Row(
               children: [
                 CircleAvatar(child: Image.asset(home2Image), backgroundColor: Colors.white,),
                 SizedBox(width: 14,),
                 Expanded(
                   child: Column(
                     crossAxisAlignment: CrossAxisAlignment.start,
                     children: [
                       Row(
                         children: [
                           Text("Home"),
                           Spacer(),
                           Row(
                             children: [
                               TouchableOpacity(child: SvgPicture.asset(editIconSvg)),
                               SizedBox(width: 16,),

                               TouchableOpacity(child: SvgPicture.asset(deleteIconSvg)),
                            
                             ],
                           )
                         ],
                       ),
                       SizedBox(height: 9,),
                       Text("2464 Royal Ln. Ikeja, Lagos State 45463", textAlign: TextAlign.start,)
                     ],
                   ),
                 )
               ],
             ),
           )
          ],
        ),
      ),
    );
  }
}

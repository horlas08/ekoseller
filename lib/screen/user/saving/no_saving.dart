import 'package:dev_utils/extensions/context_extensions.dart';
import 'package:ekoseller/core/constant/image_path.dart';
import 'package:ekoseller/core/constant/route.constant.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/themes/styles/styles.dart';

class NoSaving extends StatelessWidget {
  const NoSaving({super.key});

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
                padding: const EdgeInsets.all(18.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Spacer(),
                    Image.asset(noSavingImage, height: 207,fit: BoxFit.scaleDown,),
                    Text("Nothing here!! click add pocket to create a pocket", style: headingBold.copyWith(
                      fontSize: 17,
                      height: 25/17
                    ), textAlign: TextAlign.center,),
                    SizedBox(height: 31,),
                    GestureDetector(
                      onTap: () {
                        context.pushNamed(UserRoute.addSaving);
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          CircleAvatar(child: Icon(Icons.add, color: Colors.white, size: 16,), backgroundColor: context.primaryColor, radius: 10,),
                          SizedBox(width: 18,),
                          Text("Add Pocket")
                        ],
                      ),
                    ),
                    Spacer(),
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

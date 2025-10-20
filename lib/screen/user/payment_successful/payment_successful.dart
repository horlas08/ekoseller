import 'package:ekoseller/core/components/app_button.dart';
import 'package:ekoseller/core/constant/image_path.dart';
import 'package:ekoseller/core/constant/route.constant.dart';
import 'package:ekoseller/core/themes/styles/styles.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class PaymentSuccessful extends StatelessWidget {
  final String title;
  final String description;

  const PaymentSuccessful({
    super.key,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(

        child: Padding(
          padding: const EdgeInsets.all(31.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Spacer(),
              Image.asset(successImage, fit: BoxFit.contain),
              Text(
                title,
                style: headingBold.copyWith(fontSize: 20),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 14),
              Text(
                description,
                style: headingBold.copyWith(fontSize: 14, height: 1.2),
                textAlign: TextAlign.center,
              ),
              Spacer(),
              AppButton(text: "Go to home", onTap: () => context.goNamed(UserRoute.home),)
            ],
          ),
        ),
      ),
    );
  }
}

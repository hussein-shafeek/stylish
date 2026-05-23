import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stylish/core/utils/app_styles.dart';
import 'package:stylish/core/widgets/custom_button.dart';
import 'package:go_router/go_router.dart';

class GetStartedViewBody extends StatelessWidget {
  const GetStartedViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Background Image
        Image.asset(
          'assets/images/getStart.png',
          width: double.infinity,
          height: double.infinity,
          fit: BoxFit.cover,
        ),

        // Gradient Overlay for better text readability
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.transparent,
                Colors.black.withValues(alpha: 0.1),
                Colors.black.withValues(alpha: 0.7),
              ],
              stops: const [0.5, 0.7, 1.0],
            ),
          ),
        ),

        // Content
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 37.w, vertical: 34.h),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                'You want Authentic, here you go!',
                textAlign: TextAlign.center,
                style: AppTextStyles.bold36.copyWith(color: Colors.white),
              ),
              SizedBox(height: 14.h),
              Text(
                'Find it here, buy it now!',
                textAlign: TextAlign.center,
                style: AppTextStyles.regular14.copyWith(color: Colors.white),
              ),
              SizedBox(height: 44.h),
              CustomButton(
                text: 'Get Started',
                onPressed: () {
                  context.goNamed('home');
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}

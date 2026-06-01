import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stylish/features/profile/presentation/views/widgets/profile_avatar_section.dart';
import 'package:stylish/features/profile/presentation/views/widgets/profile_details_form.dart';

class ProfileViewBody extends StatelessWidget {
  const ProfileViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          children: [
            SizedBox(height: 24.h),
            const ProfileAvatarSection(),
            SizedBox(height: 32.h),
            const ProfileDetailsForm(),
            SizedBox(height: 40.h),
          ],
        ),
      ),
    );
  }
}

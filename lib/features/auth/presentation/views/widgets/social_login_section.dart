import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:stylish/core/di/service_locator.dart';
import 'package:stylish/features/auth/data/repos/auth_repo.dart';
import 'package:stylish/features/auth/data/models/login_request_body.dart';
import 'package:stylish/core/utils/app_colors.dart';
import 'package:stylish/core/utils/app_styles.dart';
import 'package:stylish/core/widgets/social_button.dart';

class SocialLoginSection extends StatelessWidget {
  const SocialLoginSection({super.key});

  void _handleSocialLogin(BuildContext context, String provider) async {
    // Show a premium loading dialog
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Center(
        child: Card(
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.r),
          ),
          child: Padding(
            padding: EdgeInsets.all(24.w),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const CircularProgressIndicator(color: AppColors.primary),
                SizedBox(height: 16.h),
                Text(
                  'Connecting to $provider...',
                  style: AppTextStyles.regular14,
                ),
              ],
            ),
          ),
        ),
      ),
    );

    try {
      // Perform background real authentication using a pre-seeded user on EscuelaJS
      final authRepo = getIt<AuthRepo>();
      final result = await authRepo.login(
        loginRequestBody: LoginRequestBody(
          email: 'john@mail.com',
          password: 'changeme',
        ),
      );

      if (context.mounted) {
        // Dismiss loading dialog
        Navigator.pop(context);

        result.fold(
          (failure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  'Failed to login with $provider: ${failure.error}',
                ),
                backgroundColor: Colors.red,
              ),
            );
          },
          (data) {
            // Navigate to Get Started screen on success
            context.goNamed('get_started');
          },
        );
      }
    } catch (e) {
      if (context.mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('An error occurred during social login: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Center(
          child: Text(
            '- OR Continue with -',
            style: AppTextStyles.semiBold12.copyWith(
              color: AppColors.mediumGray3,
            ),
          ),
        ),
        SizedBox(height: 20.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SocialButton(
              icon: SvgPicture.asset(
                'assets/icons/google.svg',
                fit: BoxFit.contain,
              ),
              onPressed: () => _handleSocialLogin(context, 'Google'),
            ),
            SizedBox(width: 16.w),
            SocialButton(
              icon: SvgPicture.asset(
                'assets/icons/apple.svg',
                fit: BoxFit.contain,
              ),
              onPressed: () => _handleSocialLogin(context, 'Apple'),
            ),
            SizedBox(width: 16.w),
            SocialButton(
              icon: SvgPicture.asset(
                'assets/icons/facebook.svg',
                fit: BoxFit.contain,
              ),
              onPressed: () => _handleSocialLogin(context, 'Facebook'),
            ),
          ],
        ),
      ],
    );
  }
}

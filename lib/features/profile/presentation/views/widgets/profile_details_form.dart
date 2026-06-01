import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stylish/features/profile/data/mock_profile_data.dart';
import 'package:stylish/features/profile/presentation/views/widgets/profile_text_field.dart';

class ProfileDetailsForm extends StatelessWidget {
  const ProfileDetailsForm({super.key});

  @override
  Widget build(BuildContext context) {
    final data = mockProfileData;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle('Personal Details'),
        SizedBox(height: 16.h),
        ProfileTextField(
          label: 'Email Address',
          initialValue: data.personalDetails.email,
        ),
        SizedBox(height: 16.h),
        ProfileTextField(
          label: 'Password',
          initialValue: data.personalDetails.password,
          isPassword: true,
          bottomActionText: 'Change Password',
          onBottomActionPressed: () {},
        ),
        
        SizedBox(height: 24.h),
        const Divider(color: Color(0xFFE5E5E5)),
        SizedBox(height: 24.h),
        
        _buildSectionTitle('Business Address Details'),
        SizedBox(height: 16.h),
        ProfileTextField(
          label: 'Pincode',
          initialValue: data.businessAddress.pincode,
        ),
        SizedBox(height: 16.h),
        ProfileTextField(
          label: 'Address',
          initialValue: data.businessAddress.address,
        ),
        SizedBox(height: 16.h),
        ProfileTextField(
          label: 'City',
          initialValue: data.businessAddress.city,
        ),
        SizedBox(height: 16.h),
        ProfileTextField(
          label: 'State',
          initialValue: data.businessAddress.state,
          suffixIcon: Icon(Icons.keyboard_arrow_down, color: Colors.grey, size: 20.w),
        ),
        SizedBox(height: 16.h),
        ProfileTextField(
          label: 'Country',
          initialValue: data.businessAddress.country,
        ),
        
        SizedBox(height: 24.h),
        const Divider(color: Color(0xFFE5E5E5)),
        SizedBox(height: 24.h),
        
        _buildSectionTitle('Bank Account Details'),
        SizedBox(height: 16.h),
        ProfileTextField(
          label: 'Bank Account Number',
          initialValue: data.bankAccountDetails.accountNumber,
        ),
        SizedBox(height: 16.h),
        ProfileTextField(
          label: 'Account Holder\'s Name',
          initialValue: data.bankAccountDetails.accountHolderName,
        ),
        SizedBox(height: 16.h),
        ProfileTextField(
          label: 'IFSC Code',
          initialValue: data.bankAccountDetails.ifscCode,
        ),
        
        SizedBox(height: 32.h),
        SizedBox(
          width: double.infinity,
          height: 48.h,
          child: ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFF83758), // Pink/Red color
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8.r),
              ),
              elevation: 0,
            ),
            child: Text(
              'Save',
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 16.sp,
        fontWeight: FontWeight.bold,
        color: Colors.black,
      ),
    );
  }
}

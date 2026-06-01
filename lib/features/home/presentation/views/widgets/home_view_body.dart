import 'package:flutter/material.dart';
import 'home_view_body/home_view_body_content.dart';

class HomeViewBody extends StatelessWidget {
  final VoidCallback? onProfileTap;
  const HomeViewBody({super.key, this.onProfileTap});

  @override
  Widget build(BuildContext context) {
    return HomeViewBodyContent(onProfileTap: onProfileTap);
  }
}

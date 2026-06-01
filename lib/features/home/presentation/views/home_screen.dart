import 'package:flutter/material.dart';
import 'package:stylish/features/home/presentation/views/widgets/main_navigation_body.dart';
import 'package:stylish/features/home/presentation/views/widgets/custom_bottom_nav_bar.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: MainNavigationBody(
          currentIndex: _currentIndex,
          onProfileTap: () => setState(() => _currentIndex = 4),
        ),
      ),
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            _currentIndex = 2; // Switch to the Cart page placeholder
          });
        },
        backgroundColor: _currentIndex == 2
            ? const Color(0xFFF83758)
            : Colors.white,
        elevation: 4,
        shape: const CircleBorder(),
        child: SvgPicture.asset(
          'assets/icons/shopping-cart.svg',
          width: 24,
          height: 24,
          colorFilter: ColorFilter.mode(
            _currentIndex == 2 ? Colors.white : Colors.black,
            BlendMode.srcIn,
          ),
        ),
      ),
      floatingActionButtonLocation: const _CustomCenterDocked(),
    );
  }
}

class _CustomCenterDocked extends FloatingActionButtonLocation {
  const _CustomCenterDocked();

  @override
  Offset getOffset(ScaffoldPrelayoutGeometry scaffoldGeometry) {
    final Offset offset = FloatingActionButtonLocation.centerDocked.getOffset(
      scaffoldGeometry,
    );
    return Offset(offset.dx, offset.dy + 20.0); // Move down slightly
  }
}

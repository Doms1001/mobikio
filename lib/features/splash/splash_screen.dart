import 'dart:math';
import 'package:flutter/material.dart';
import 'package:mobi_kio/features/onboarding/screens/onboarding_screen.dart';

// 🔹 FIRST SPLASH SCREEN
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (context) => SecondSplashScreen()),
          );
        },
        child: Stack(
          children: [
            // Background
            Positioned.fill(
              child: Image.asset('assets/img/splash_bg.png', fit: BoxFit.cover),
            ),

            // Center Logo
            Center(
              child: Image.asset(
                'assets/img/finalapp_logo.png',
                width: MediaQuery.of(context).size.width * 0.6,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// 🔥 SECOND SPLASH SCREEN WITH ANIMATION
class SecondSplashScreen extends StatefulWidget {
  @override
  _SecondSplashScreenState createState() => _SecondSplashScreenState();
}

class _SecondSplashScreenState extends State<SecondSplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  late Animation<Offset> topSlide;
  late Animation<Offset> bottomSlide;
  late Animation<double> rotation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 3),
    );

    // Slide animations
    topSlide = Tween<Offset>(
      begin: Offset(0, -1),
      end: Offset(0, 0),
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    bottomSlide = Tween<Offset>(
      begin: Offset(0, 1),
      end: Offset(0, 0),
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    // Coin-style rotation (180°)
    rotation = Tween<double>(
      begin: 0,
      end: 2 * pi,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

    _controller.forward();

    // Navigate to onboarding after animation
    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => const OnboardingScreen()),
        );
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // 🔥 3D COIN ROTATION LOGO
  Widget buildAnimatedLogo() {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Transform(
          alignment: Alignment.center,
          transform: Matrix4.identity()
            ..setEntry(3, 2, 0.001) // perspective
            ..rotateY(rotation.value),
          child: Image.asset(
            'assets/img/finalapp_logo.png',
            width: MediaQuery.of(context).size.width * 0.5,
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 🔹 Top sliding design
          SlideTransition(
            position: topSlide,
            child: Align(
              alignment: Alignment.topCenter,
              child: Image.asset(
                'assets/img/welcome_topdesign.png',
                fit: BoxFit.cover,
                width: double.infinity,
              ),
            ),
          ),

          // 🔹 Bottom sliding design (flipped)
          SlideTransition(
            position: bottomSlide,
            child: Align(
              alignment: Alignment.bottomCenter,
              child: Transform(
                alignment: Alignment.center,
                transform: Matrix4.rotationX(pi),
                child: Image.asset(
                  'assets/img/welcome_topdesign.png',
                  fit: BoxFit.cover,
                  width: double.infinity,
                ),
              ),
            ),
          ),

          // 🔥 Center animated logo
          Center(child: buildAnimatedLogo()),
        ],
      ),
    );
  }
}


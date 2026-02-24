import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:shop/core/themes/color_manager.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _logoController;
  late AnimationController _gradientController;
  late AnimationController _dotsController;

  late Animation<double> _logoScale;
  late Animation<double> _logoOpacity;
  late Animation<double> _logoBlur;
  late Animation<Color?> _gradColor1;
  late Animation<Color?> _gradColor2;

  String fullText = "Shoppy";
  String displayedText = "";

  @override
  void initState() {
    super.initState();

    _gradientController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat(reverse: true);
    _gradColor1 = ColorTween(
      begin: ColorManager.primaryColor,
      end: const Color.fromARGB(255, 10, 150, 70),
    ).animate(_gradientController);
    _gradColor2 = ColorTween(
      begin: const Color.fromARGB(255, 6, 122, 54),
      end: const Color.fromARGB(255, 0, 200, 100),
    ).animate(_gradientController);

    _logoController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    );
    _logoScale = Tween<double>(begin: 0.5, end: 1).animate(
      CurvedAnimation(parent: _logoController, curve: Curves.elasticOut),
    );
    _logoOpacity = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: _logoController, curve: Curves.easeIn));
    _logoBlur = Tween<double>(
      begin: 15,
      end: 0,
    ).animate(CurvedAnimation(parent: _logoController, curve: Curves.easeOut));

    _logoController.forward();

    _dotsController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    )..repeat();

    Future.delayed(const Duration(milliseconds: 800), () {
      _animateText();
    });

    Timer(const Duration(seconds: 4), () {
      Navigator.pushReplacementNamed(context, '/home');
    });
  }

  void _animateText() async {
    for (int i = 0; i < fullText.length; i++) {
      await Future.delayed(const Duration(milliseconds: 120));
      setState(() {
        displayedText += fullText[i];
      });
    }
  }

  @override
  void dispose() {
    _logoController.dispose();
    _gradientController.dispose();
    _dotsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _gradientController,
      builder: (context, child) {
        return Scaffold(
          body: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [_gradColor1.value!, _gradColor2.value!],
              ),
            ),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  AnimatedBuilder(
                    animation: _logoController,
                    builder: (context, child) {
                      return Opacity(
                        opacity: _logoOpacity.value,
                        child: Transform.scale(
                          scale: _logoScale.value,
                          child: ImageFiltered(
                            imageFilter: ImageFilter.blur(
                              sigmaX: _logoBlur.value,
                              sigmaY: _logoBlur.value,
                            ),
                            child: Image.asset(
                              "assets/images/shop_logo.png",
                              width: 180,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 25),

                  Text(
                    displayedText,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 42,
                      fontWeight: FontWeight.bold,
                      shadows: [
                        Shadow(
                          blurRadius: 12,
                          color: Colors.white.withOpacity(0.5),
                          offset: const Offset(0, 0),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

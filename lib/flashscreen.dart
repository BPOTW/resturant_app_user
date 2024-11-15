import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'colors.dart';
// import 'package:resturant_app/colors.dart';
import 'login_signup.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'main.dart';

class flashScreen extends StatefulWidget {
  const flashScreen({super.key});

  @override
  State<flashScreen> createState() => _flashScreenState();
}

class _flashScreenState extends State<flashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _logoController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _textSlideAnimation;
  late Animation<double> _bounceAnimation;
  @override
  void initState() {
    super.initState();
    delay();

    // Logo bounce and fade animation
    _logoController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    _bounceAnimation = CurvedAnimation(
      parent: _logoController,
      curve: Curves.elasticOut,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _logoController, curve: Curves.easeIn),
    );

    // Text slide animation
    _textSlideAnimation =
        Tween<Offset>(begin: const Offset(0, 0.5), end: Offset.zero).animate(
      CurvedAnimation(
        parent: _logoController,
        curve: const Interval(0.5, 1.0, curve: Curves.easeOut),
      ),
    );

    // Start the animation
    _logoController.forward();
  }

  Future<bool?> get_login_status() async {
    final prefs = await SharedPreferences.getInstance();

    final value = prefs.getBool('is_logged_in');
    return value;
  }

  Future get_login_phone() async {
    final prefs = await SharedPreferences.getInstance();

    final value = prefs.getString('phone');
    return value;
  }

  @override
  void dispose() {
    _logoController.dispose();
    super.dispose();
  }

  void delay() {
    Future.delayed(const Duration(milliseconds: 2200), () {
      get_login_status().then((value) {
        if (value == true) {
          Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => const MyHomePage(
                      title: 'home',
                    )),
          );
        } else {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const login_signup()),
          );
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background_white,
      resizeToAvoidBottomInset: true,
      body: Stack(
        children: [
          Image.asset(
            'assets/imgs/melted_cheeze.png',
            width: double.infinity,
            fit: BoxFit.cover,
            filterQuality: FilterQuality.high,
          ),
          Center(
            child: Container(
              color: transparent,
              width: 200,
              height: 200,
              child: Stack(
                children: [
                  // Logo with bounce and fade effect
                  FadeTransition(
                    opacity: _fadeAnimation,
                    child: ScaleTransition(
                      scale: _bounceAnimation,
                      child: Image.asset(
                        'assets/imgs/logo.png',
                        width: 200,
                        height: 200,
                      ),
                    ),
                  ),
                  // Text with delayed fade-in and slide-up effect
                  Positioned(
                    bottom: 25,
                    left: 56,
                    child: FadeTransition(
                      opacity: _fadeAnimation,
                      child: SlideTransition(
                        position: _textSlideAnimation,
                        child: Text(
                          'Mr. Pizza',
                          style: GoogleFonts.dynaPuff(
                            color: const Color(0xFFffb642),
                            fontSize: 18,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

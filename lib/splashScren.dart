
import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';
import 'package:service_provider/featchers/auth/presentation_layer/screens/login.dart';
import 'package:service_provider/featchers/super.dart'; 
import 'dart:async';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final box = GetStorage();
  
  double _scale = 0.1;    
  double _opacity = 0.0;  
  
 
  @override
  void initState() {
    super.initState();
    _startAnimation();
    
    _checkTokenAndNavigate();
  }

  void _startAnimation() {
    
    Future.delayed(const Duration(milliseconds: 200), () {
      if (mounted) {
        setState(() {
          _scale = 1.0;   
          _opacity = 1.0; 
        });
      }
    });
  }

  void _checkTokenAndNavigate() async {
    await Future.delayed(const Duration(milliseconds: 3500));

    bool hasToken = box.hasData('token') && box.read('token') != null;

    if (mounted) {
      if (hasToken) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const SuperScreen()),
        );
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const LogIn()),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
           
            AnimatedOpacity(
              duration: const Duration(milliseconds: 1000), 
              opacity: _opacity,
              child: AnimatedScale(
                duration: const Duration(milliseconds: 1200), 
                scale: _scale,
                curve: Curves.easeOutBack, 
                child: Image.asset(
                  'asset/images/Simplification.png',
                  width: 180,
                  height: 180,
                ),
              ),
            ),
            const SizedBox(height: 40),
            AnimatedOpacity(
              duration: const Duration(milliseconds: 800),
              opacity: _opacity,
              child: const CircularProgressIndicator(
                color: Colors.blue,
                strokeWidth: 3,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
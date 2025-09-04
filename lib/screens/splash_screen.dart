import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';

import 'notes_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 5), () {
      Navigator.pushReplacement(
        context, 
        MaterialPageRoute(
          builder: (context) => NotesScreen(),
          ),
          );
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
              ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: Image.asset(
                'assets/icons/splash.gif',
                width: 200,
                height: 200,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(height: 20,),
            SizedBox(
  width: 250.0,
  child: DefaultTextStyle(
    style: const TextStyle(
      fontSize: 24.0,
      fontFamily: 'Agne',
    ),
    child: AnimatedTextKit(
      animatedTexts: [
        TypewriterAnimatedText('Capture your thoughts, anytime',
          textStyle: TextStyle(
            fontWeight: FontWeight.bold, 
            color: Colors.grey[400],
            ),
            speed: Duration(milliseconds: 100),
            ),
      ],
      onTap: () {},
    ),
  ),
)
            ],
          ),
        
      ),
    );
  }
}
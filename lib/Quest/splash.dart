import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:quest_game/home_screen.dart';
// 👇 Don't forget to import your Home screen!
// import 'package:quest_game/home.dart'; 

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  
  @override
  void initState() {
    super.initState();
    // Start the timer as soon as the screen loads
    _navigateToHome();
  }

  Future<void> _navigateToHome() async {
    // 1. Wait for exactly 5 seconds
    await Future.delayed(const Duration(seconds: 3));

    // 2. Check if the widget is still active (prevents memory leak crashes)
    if (mounted) {
      // 3. Navigate to the Home screen and remove the Splash screen from history
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomeScreen()), // 👈 Replace 'Home()' with your actual home screen class name
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/profile/splash.jpg'),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(
              Colors.black45, 
              BlendMode.darken,
            ),
          ),
        ),
        
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(flex: 3), 

              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.1), 
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white24, width: 2),
                ),
                child: const Icon(
                  Icons.explore_outlined, 
                  size: 50, 
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 24),

              Text(
                'QUEST',
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 42,
                  fontWeight: FontWeight.w800, 
                  letterSpacing: 8.0, 
                ),
              ),
              Text(
                'ACADEMY',
                style: GoogleFonts.poppins(
                  color: Colors.deepPurpleAccent.shade100, 
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  letterSpacing: 12.0, 
                ),
              ),

              const Spacer(flex: 2), 

              Text(
                'Loading...',
                style: GoogleFonts.poppins(
                  color: Colors.white70,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 1.5,
                ),
              ),
              const SizedBox(height: 16),
              
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 60), 
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10), 
                  child: const LinearProgressIndicator(
                    minHeight: 6, 
                    color: Colors.deepPurpleAccent,
                    backgroundColor: Colors.white24, 
                  ),
                ),
              ),
              
              const SizedBox(height: 40), 
            ],
          ),
        ),
      ),
    );
  }
}
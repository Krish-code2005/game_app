import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:confetti/confetti.dart';
import 'package:quest_game/home_screen.dart'; // 1. IMPORT THE PACKAGE

class Reward extends StatefulWidget {
  const Reward({super.key});

  @override
  State<Reward> createState() => _RewardState();
}

class _RewardState extends State<Reward> {
  late ConfettiController _confettiController; // 2. DEFINE CONTROLLER

  @override
  void initState() {
    super.initState();
    // Initialize controller and set duration of explosion to 3 seconds
    _confettiController = ConfettiController(duration: const Duration(seconds: 3));
    
    // Play the confetti automatically as soon as the widget loads
    _confettiController.play();
  }

  @override
  void dispose() {
    _confettiController.dispose(); // Always dispose controllers!
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack( // 3. USE A STACK so confetti falls OVER your UI components
          children: [
            Center(
              child: Padding(
                padding: const EdgeInsets.only(top: 100),
                child: Column(
                  children: [
                    Text(
                      'Congratulations!',
                      style: GoogleFonts.poppins(
                        color: const Color.fromARGB(255, 53, 0, 200),
                        fontWeight: FontWeight.w600,
                        fontSize: 22,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'You have completed',
                      style: GoogleFonts.poppins(
                        color: const Color.fromARGB(221, 43, 43, 43),
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),
                    Text(
                      'the quest successfully.',
                      style: GoogleFonts.poppins(
                        color: const Color.fromARGB(221, 43, 43, 43),
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Image.asset('assets/profile/logo.png'),
                    const SizedBox(height: 20),
                    Text(
                      ' +40 XP',
                      style: GoogleFonts.poppins(
                        color: const Color.fromARGB(255, 0, 148, 32),
                        fontWeight: FontWeight.bold,
                        fontSize: 32,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: Colors.deepPurpleAccent.withOpacity(0.2),
                            width: 1.5,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.04),
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 14.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: Colors.amber.withOpacity(0.15),
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.star_rounded,
                                  color: Colors.amber,
                                  size: 28,
                                ),
                              ),
                              const SizedBox(width: 20),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    'Total XP',
                                    style: GoogleFonts.poppins(
                                      color: Colors.black54,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 14,
                                    ),
                                  ),
                                  Text(
                                    '290',
                                    style: GoogleFonts.poppins(
                                      color: Colors.black87,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 22,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Center(
                      child: OutlinedButton(
                        onPressed: () => Navigator.push(
                        context, 
                        MaterialPageRoute(builder: (context) => const HomeScreen()), // Added ( ) around context and () to HomeScreen
                      ),
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: Colors.deepPurpleAccent, width: 2),
                          backgroundColor: Colors.deepPurpleAccent,
                          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'Back Home',
                              style: GoogleFonts.poppins(
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                                fontSize: 18,
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
            
            // 4. THE CONFETTI WIDGET
            Align(
              alignment: Alignment.topCenter, // Confetti blasts from top-center downwards
              child: ConfettiWidget(
                confettiController: _confettiController,
                blastDirectionality: BlastDirectionality.explosive, // Shoots out in all directions 
                shouldLoop: false, 
                colors: const [
                  Colors.green,
                  Colors.blue,
                  Colors.pink,
                  Colors.orange,
                  Colors.purple,
                  Colors.amber,
                ], // Customize the particle colors
                numberOfParticles: 10, // Customize particle amount per frame burst
                gravity: 0.1, // Speed of falling
              ),
            ),
          ],
        ),
      ),
    );
  }
}
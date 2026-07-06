import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:quest_game/Quest/memory_game.dart';
import 'package:quest_game/home_screen.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        scrolledUnderElevation: 0,
        elevation: 0,
        title: Text(
          'My Profile',
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
        ),
      ),
      bottomNavigationBar: BottomAppBar(
  color: Colors.white,
  elevation: 0,
  // Using SafeArea handles the device's bottom padding automatically
  child: SafeArea(
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        // Home Item
        GestureDetector(
          onTap: () {
           Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>HomeScreen()));
          },
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center, // Centers content vertically
            children: [
              const Icon(
                Icons.home, 
                color: Colors.grey,
              ),
              const SizedBox(height: 2), // Reduced slightly to save vertical space
              Text(
                'Home',
                 style: GoogleFonts.poppins(
                  color: Colors.grey,
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ),

        // Quests Item
        GestureDetector(
          onTap: () {
             Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>MemoryGame()));
          },
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.task_outlined, 
                color: Colors.grey,
              ),
              const SizedBox(height: 2),
              Text(
                'Quests',
                style: GoogleFonts.poppins(
                  color: Colors.grey,
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ),

        // Leaderboard Item
        GestureDetector(
          onTap: () {
          
          },
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.leaderboard_outlined, 
                color: Colors.grey,
              ),
              const SizedBox(height: 2),
              Text(
                'Leaderboard',
                style: GoogleFonts.poppins(
                  color: Colors.grey,
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ),

        // Profile Item
        GestureDetector(
          onTap: () {
             Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Profile()));
          },
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.person, 
                color: Colors.deepPurpleAccent,
              ),
              const SizedBox(height: 2),
              Text(
                'Profile',
                style: GoogleFonts.poppins(
                  color: Colors.deepPurpleAccent,
                  fontSize: 11, // Slightly smaller font ensures safety on small screens
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  ),
),

      body: SingleChildScrollView( // Added to prevent vertical overflow on smaller screens
        child: Column(
          children: [
            // --- HEADER ---
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
              color: Colors.deepPurpleAccent,
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 30,
                    backgroundImage: AssetImage('assets/profile/krish.jpg'),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Krish',
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                        Text(
                          'Level 3 Explorer',
                          style: GoogleFonts.poppins(
                            color: Colors.white70,
                            fontWeight: FontWeight.w500,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'XP 250',
                          style: GoogleFonts.poppins(
                            color: Colors.amberAccent,
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
                          ),
                        ),
                        const SizedBox(height: 6),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: const LinearProgressIndicator(
                            color: Colors.amberAccent, // Changed from deepPurpleAccent so it is visible against the background!
                            backgroundColor: Colors.white24,
                            minHeight: 6,
                            value: 0.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // --- LIST ITEMS ---
            
            // Edit Profile (Kept Accent Color)
            ListTile(
              leading: const Icon(Icons.edit, color: Colors.deepPurpleAccent),
              title: Text('Edit Profile', style: GoogleFonts.poppins(fontWeight: FontWeight.w500, color: Colors.deepPurpleAccent)),
              onTap: () {},
            ),
            const Divider(),

            // Badges (Changed to Grey)
            ListTile(
              leading: const Icon(Icons.badge_outlined, color: Colors.grey),
              title: Text('Badges', style: GoogleFonts.poppins(fontWeight: FontWeight.w500, color: Colors.grey)),
              onTap: () {},
            ),
            const Divider(),

            // My Progress (Changed to Grey)
            ListTile(
              leading: const Icon(Icons.stacked_bar_chart_outlined, color: Colors.grey),
              title: Text('My Progress', style: GoogleFonts.poppins(fontWeight: FontWeight.w500, color: Colors.grey)),
              onTap: () {},
            ),
            const Divider(),

            // Audio Setting (Changed to Grey)
            ListTile(
              leading: const Icon(Icons.volume_down, color: Colors.grey),
              title: Text('Audio Setting', style: GoogleFonts.poppins(fontWeight: FontWeight.w500, color: Colors.grey)),
              onTap: () {},
            ),
            const Divider(),

            // Theme (Changed to Grey)
            ListTile(
              leading: const Icon(Icons.calendar_month, color: Colors.grey),
              title: Text('Theme', style: GoogleFonts.poppins(fontWeight: FontWeight.w500, color: Colors.grey)),
              onTap: () {},
            ),
            const Divider(),

            // Help & Support (Changed to Grey)
            ListTile(
              leading: const Icon(Icons.info_outline, color: Colors.grey),
              title: Text('Help & Support', style: GoogleFonts.poppins(fontWeight: FontWeight.w500, color: Colors.grey)),
              onTap: () {},
            ),
            const Divider(),

            // About App (Changed to Grey)
            ListTile(
              leading: const Icon(Icons.help_outline_outlined, color: Colors.grey),
              title: Text('About App', style: GoogleFonts.poppins(fontWeight: FontWeight.w500, color: Colors.grey)),
              onTap: () {},
            ),
            const Divider(),

            // Logout (Kept Red Accent)
            ListTile(
              leading: const Icon(Icons.logout_outlined, color: Colors.redAccent),
              title: Text('Logout', style: GoogleFonts.poppins(fontWeight: FontWeight.w500, color: Colors.redAccent)),
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }
}
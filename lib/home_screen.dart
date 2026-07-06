import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:quest_game/Quest/memory_game.dart';
import 'package:quest_game/profile.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold
    (
      backgroundColor: const Color.fromARGB(255, 247, 247, 247),
      appBar: AppBar(
        title: Text('Quest Academy'),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Icon(Icons.notifications_outlined),
          )
        ],
      ) ,
     drawer: Drawer(
  backgroundColor: Colors.white,
  child: SafeArea(
    child: Column(
      children: [
        // --- DRAWER HEADER ---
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
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),

        // --- FIXED MENU LIST ITEMS ---
        ListTile(
          leading: const Icon(Icons.home_rounded, color: Colors.deepPurpleAccent),
          title: Text('Home', style: GoogleFonts.poppins(fontWeight: FontWeight.w600, color: Colors.deepPurpleAccent)), // 👈 Using title now!
          onTap: () {},
        ),
        ListTile(
          leading: const Icon(Icons.task_outlined, color: Colors.black54),
          title: Text('Quests', style: GoogleFonts.poppins(fontWeight: FontWeight.w500)), 
          onTap: () {},
        ),
        ListTile(
          leading: const Icon(Icons.star_border_outlined, color: Colors.black54),
          title: Text('Rewards', style: GoogleFonts.poppins(fontWeight: FontWeight.w500)),
          onTap: () {},
        ),
        ListTile(
          leading: const Icon(Icons.leaderboard_outlined, color: Colors.black54),
          title: Text('Leaderboard', style: GoogleFonts.poppins(fontWeight: FontWeight.w500)),
          onTap: () {},
        ),
        ListTile(
          leading: const Icon(Icons.person_outline, color: Colors.black54),
          title: Text('Profile', style: GoogleFonts.poppins(fontWeight: FontWeight.w500)),
          onTap: () {},
        ),
        
        const Divider(indent: 16, endIndent: 16), // Added nice padding to the divider line
        
        ListTile(
          leading: const Icon(Icons.settings_outlined, color: Colors.black54),
          title: Text('Settings', style: GoogleFonts.poppins(fontWeight: FontWeight.w500)),
          onTap: () {},
        ),
        ListTile(
          leading: const Icon(Icons.help_outline_rounded, color: Colors.black54),
          title: Text('Help & Support', style: GoogleFonts.poppins(fontWeight: FontWeight.w500)),
          onTap: () {},
        ),
        ListTile(
          leading: const Icon(Icons.info_outline, color: Colors.black54),
          title: Text('About Us', style: GoogleFonts.poppins(fontWeight: FontWeight.w500)),
          onTap: () {},
        ),
        
        const Spacer(), // 💡 Pro-Tip: Pushes the logout button to the absolute bottom of the drawer!
        
        ListTile(
          leading: const Icon(Icons.logout_rounded, color: Colors.redAccent),
          title: Text('Logout', style: GoogleFonts.poppins(fontWeight: FontWeight.w600, color: Colors.redAccent)),
          onTap: () {},
        ),
        const SizedBox(height: 12),
      ],
    ),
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
            // TODO: Navigate to Home
          },
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center, // Centers content vertically
            children: [
              const Icon(
                Icons.home, 
                color: Colors.deepPurpleAccent,
              ),
              const SizedBox(height: 2), // Reduced slightly to save vertical space
              Text(
                'Home',
                style: GoogleFonts.poppins(
                  color: Colors.deepPurpleAccent,
                  fontSize: 11, // Slightly smaller font ensures safety on small screens
                  fontWeight: FontWeight.w600,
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
                Icons.person_outline, 
                color: Colors.grey,
              ),
              const SizedBox(height: 2),
              Text(
                'Profile',
                style: GoogleFonts.poppins(
                  color: Colors.grey,
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  ),
),
      body: SingleChildScrollView(
      
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    flex: 1,
                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: 30,
                          backgroundImage: AssetImage('assets/profile/krish.jpg'),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    flex: 3,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                       Text(
                      'Good Morning,',
                      style: GoogleFonts.poppins(                    // 2. Change TextStyle to GoogleFonts.poppins
                        color: Colors.black87,
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                     Text(
                      'Krish 👋',
                      style: GoogleFonts.poppins(                    // 2. Change TextStyle to GoogleFonts.poppins
                        color: Colors.black87,
                        fontWeight: FontWeight.w600,
                        fontSize: 18,
                      ),
                    ),  
                      ],
                    ),
                  )
                ],
              ),
        SizedBox(height: 20,),
                   Container(
  decoration: BoxDecoration(
    borderRadius: BorderRadius.circular(10),
    color: Colors.white,
    // 1. ADD BORDER COLOR HERE
    border: Border.all(
      color: Colors.black12, // Change this to whatever color you like
      width: 1.5,
    ),
  ),
  child: Padding(
    padding: const EdgeInsets.only(left: 8, right: 8, top: 20, bottom: 20),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Level 3 Explored',
              style: GoogleFonts.poppins(
                color: Colors.black87,
                fontWeight: FontWeight.w600,
                fontSize: 18,
              ),
            ),
            Icon(Icons.heart_broken_rounded)
          ],
        ),
        Text(
          'XP: 250/500',
          style: GoogleFonts.poppins(
            color: const Color.fromARGB(221, 112, 112, 112),
            fontWeight: FontWeight.w500,
            fontSize: 16,
          ),
        ),
        const SizedBox(height: 8), 
        
       
        ClipRRect(
          borderRadius: BorderRadius.circular(8), 
          child: const LinearProgressIndicator(
            color: Colors.deepPurpleAccent,
            backgroundColor: Color(0xFFE0E0E0), 
            minHeight: 8, 
            value: 0.5, 
          ),
        )
      ],
    ),
  ),
),
SizedBox(height: 10),
Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  children: [
         Text('🔥Top Categories', 
               style: GoogleFonts.poppins(
                color: Colors.black87,
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
              ),
               Text('See all', 
               style: GoogleFonts.poppins(
                color: Colors.deepPurpleAccent,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
              )
  ],
),
Container(
  height: 130, // A fixed height is required for CarouselView to constrain its children
  child: CarouselView(
    itemExtent: 100,
    shrinkExtent: 100, // Defines the width of each active item card
// Defines the width of the shrinking side preview cards
    elevation: 0,
    backgroundColor: Colors.transparent, // Clears default background container color
    children: [
      // Item 1
      Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12), // Keeps the asset image beautifully rounded
            child: Image.asset(
              'assets/profile/F14.PNG', // Note: Ensured standard Flutter asset path structure
              width: 60,
              height: 60,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Flutter',
            style: GoogleFonts.poppins(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: Colors.grey.shade800,
            ),
          ),
        ],
      ),

      // Item 2
      Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              'assets/profile/F15.PNG',
              width: 60,
              height: 60,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Firebase',
            style: GoogleFonts.poppins(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: Colors.grey.shade800,
            ),
          ),
        ],
      ),

      // Item 3
      Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              'assets/profile/F10.PNG',
              width: 60,
              height: 60,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Dart',
            style: GoogleFonts.poppins(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: Colors.grey.shade800,
            ),
          ),
        ],
      ),

      // Item 4
      Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              'assets/profile/F11.PNG',
              width: 60,
              height: 60,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'UI Design',
            style: GoogleFonts.poppins(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: Colors.grey.shade800,
            ),
          ),
        ],
      ),
    ],
  ),
),
Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  children: [
         Text('🏅 Achievements', 
               style: GoogleFonts.poppins(
                color: Colors.black87,
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
              ),
               Text('See all', 
               style: GoogleFonts.poppins(
                color: Colors.deepPurpleAccent,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
              )
  ],
),
Container(
  height: 130, // A fixed height is required for CarouselView to constrain its children
  child: CarouselView(
    itemExtent: 130,
    shrinkExtent: 100, // Defines the width of each active item card
// Defines the width of the shrinking side preview cards
    elevation: 0,
    backgroundColor: Colors.transparent, // Clears default background container color
    children: [
      // Item 1
      Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12), // Keeps the asset image beautifully rounded
            child: Image.asset(
              'assets/profile/F1.jpg', // Note: Ensured standard Flutter asset path structure
              width: 60,
              height: 60,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'First Login',
            style: GoogleFonts.poppins(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: Colors.grey.shade800,
            ),
          ),
        ],
      ),

      // Item 2
      Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              'assets/profile/F2.jpg',
              width: 60,
              height: 60,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '2 quests',
            style: GoogleFonts.poppins(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: Colors.grey.shade800,
            ),
          ),
        ],
      ),

      // Item 3
      Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              'assets/profile/F3.jpg',
              width: 60,
              height: 60,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'FLutter Beginner',
            style: GoogleFonts.poppins(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: Colors.grey.shade800,
            ),
          ),
        ],
      ),

    ],
  ),
),
Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  children: [
         Text('🎯 All Quests', 
               style: GoogleFonts.poppins(
                color: Colors.black87,
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
              ),
               Text('See all', 
               style: GoogleFonts.poppins(
                color: Colors.deepPurpleAccent,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
              )
  ],
),
Container(
  height: 130, // A fixed height is required for CarouselView to constrain its children
  child: CarouselView(
    itemExtent: 100,
    shrinkExtent: 100, // Defines the width of each active item card
// Defines the width of the shrinking side preview cards
    elevation: 0,
    backgroundColor: Colors.transparent, // Clears default background container color
    children: [
      // Item 1
      Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12), // Keeps the asset image beautifully rounded
            child: Image.asset(
              'assets/profile/F7.JPG', // Note: Ensured standard Flutter asset path structure
              width: 60,
              height: 60,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Puzzle',
            style: GoogleFonts.poppins(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: Colors.grey.shade800,
            ),
          ),
        ],
      ),

      // Item 2
      Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              'assets/profile/F8.JPG',
              width: 60,
              height: 60,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Code',
            style: GoogleFonts.poppins(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: Colors.grey.shade800,
            ),
          ),
        ],
      ),

      // Item 3
      Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              'assets/profile/F9.JPG',
              width: 60,
              height: 60,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Flash Card',
            style: GoogleFonts.poppins(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: Colors.grey.shade800,
            ),
          ),
        ],
      ),

      // Item 4
      Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              'assets/profile/F5.JPG',
              width: 60,
              height: 60,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Quiz',
            style: GoogleFonts.poppins(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: Colors.grey.shade800,
            ),
          ),
        ],
      ),
    ],
  ),
)

            ],
          ),
        ),
      ),
    );
  }
}
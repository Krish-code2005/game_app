import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:quest_game/music.dart';


class MemoryGame extends StatefulWidget {
  const MemoryGame({super.key});

  @override
  State<MemoryGame> createState() => _MemoryGameState();
}

class _MemoryGameState extends State<MemoryGame> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 20.0),
            child: Icon(Icons.share, size: 30,),
          )
        ],
      ),
     body: Column(
  children: [

  Padding(
  padding: const EdgeInsets.symmetric(horizontal: 20),
  child: ClipRRect(
    borderRadius: BorderRadius.circular(20), 
    child: Container(
      width: double.infinity, 
      height: 400,
      child: Image.asset(
        'assets/profile/memory.jpg',
        fit: BoxFit.cover, // 2. This forces the image to expand and fill the rounded container
      ),
    ),
  ),
),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(' Memory Game', 
                     style: GoogleFonts.poppins(
                      color: Colors.black87,
                      fontWeight: FontWeight.w600,
                      fontSize: 22,
                    ),
                    ),
                    Text(' +40 XP', 
                     style: GoogleFonts.poppins(
                      color: const Color.fromARGB(255, 0, 148, 32),
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                    ),
                   
              ],
            ),
          ),
           Padding(
             padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
             child: Text('Test your memory by matching dragon cards in the shortest time possible.', style: GoogleFonts.poppins(
                      color: Colors.black87,
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                    ),),
           ),
           Padding(
             padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
             child: Row(
             
              children: [
                Text('Difficulty',
                style: GoogleFonts.poppins(
                      color: Colors.black87,
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                    ),),
                     SizedBox(width: 90,),
                Container(
                  decoration: BoxDecoration(
                  color: Colors.orange[100],
                  borderRadius: BorderRadius.circular(10)
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    child: Text('Medium',
                    style: GoogleFonts.poppins(
                          color: const Color.fromARGB(221, 255, 149, 0),
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),),
                  ),
                )
              ],
             )
           ),
             Padding(
             padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
             child: Row(
              
              children: [
                Text('XP Reward',
                style: GoogleFonts.poppins(
                      color: Colors.black87,
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                    ),),
                     SizedBox(width: 80,),
                Container(
                  decoration: BoxDecoration(
                  color: Colors.green[100],
                  borderRadius: BorderRadius.circular(10)
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    child: Text('40 XP',
                    style: GoogleFonts.poppins(
                          color: Colors.green,
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),),
                  ),
                )
              ],
             )
           ),
             Padding(
             padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
             child: Row(
              
              children: [
                Text('Time Limit',
                style: GoogleFonts.poppins(
                      color: Colors.black87,
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                    ),),
                    SizedBox(width: 90,),
                     Text('2 mins',
                style: GoogleFonts.poppins(
                      color: Colors.black87,
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                    ),),
              
              ],
             )
           ),
           SizedBox(height: 20,),

          Center(
  child: OutlinedButton(
    onPressed: () {
             Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Music()));
          },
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
        const Icon(Icons.play_arrow, color: Colors.white),
        const SizedBox(width: 8),
        Text(
          'Start Quest',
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
    );
  }
}
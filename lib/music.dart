import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:quest_game/reward.dart'; // 1. IMPORT THE AUDIO PACKAGE

class Music extends StatefulWidget {
  const Music({super.key});

  @override
  State<Music> createState() => _MusicState();
}

class _MusicState extends State<Music> {
  // 2. CREATE PLAYER AND STATE VARIABLES
  final AudioPlayer _audioPlayer = AudioPlayer();
  bool _isPlaying = false;
  double _currentProgress = 0.0;
  double _currentVolume = 0.5;

  @override
  @override
void initState() {
  super.initState();
  _startPlayback();

  // 1. LISTEN FOR THE AUDIO TO FINISH PLAYING
  _audioPlayer.onPlayerComplete.listen((event) {
    // 2. NAVIGATE TO THE NEXT SCREEN AUTOMATICALLY
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const Reward()), 
    );
  });
}

  // 3. LOGIC TO PLAY AUDIO AUTOMATICALLY
  Future<void> _startPlayback() async {
    try {
      // Set initial volume
      await _audioPlayer.setVolume(_currentVolume);
      
      // Play your asset file automatically on screen entry
      await _audioPlayer.play(AssetSource('profile/success.mp3'));
      
      setState(() {
        _isPlaying = true;
      });
    } catch (e) {
      print("Error loading audio: $e");
    }
  }

  // Toggle Play and Pause manually
  Future<void> _togglePlayback() async {
    if (_isPlaying) {
      await _audioPlayer.pause();
    } else {
      await _audioPlayer.play(AssetSource('profile/success.mp3'));
    }
    setState(() {
      _isPlaying = !_isPlaying;
    });
  }

  @override
  void dispose() {
    // 4. CLEAN UP AND RELEASE THE MEMORY WHEN EXITING THE SCREEN
    _audioPlayer.stop();
    _audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                'Audio Playing',
                style: GoogleFonts.poppins(color: Colors.black54, fontSize: 14, fontWeight: FontWeight.w500),
              ),
              Text(
                'Sound Playing',
                style: GoogleFonts.poppins(color: Colors.black87, fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 40),
              CircleAvatar(
                radius: 70,
                backgroundColor: Colors.deepPurpleAccent.withOpacity(0.1),
                child: const Icon(Icons.music_note, size: 50, color: Colors.deepPurpleAccent),
              ),
              const SizedBox(height: 30),
              Text(
                'success.mp3',
                style: GoogleFonts.poppins(color: Colors.black87, fontSize: 18, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 15),
              Slider(
                value: _currentProgress,
                min: 0.0,
                max: 3.0,
                activeColor: Colors.deepPurpleAccent,
                inactiveColor: Colors.grey[200],
                onChanged: (value) {
                  setState(() {
                    _currentProgress = value;
                  });
                },
              ),
              const SizedBox(height: 35),
              
              // Media Playback Controls
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.skip_previous_rounded, size: 36, color: Colors.deepPurpleAccent),
                  ),
                  const SizedBox(width: 20),
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.deepPurpleAccent,
                    child: IconButton(
                      onPressed: _togglePlayback, // 5. WIRE UP THE TOGGLE ACTION
                      icon: Icon(
                        _isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded, // Dynamic icon swap
                        size: 30, 
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(width: 20),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.skip_next_rounded, size: 36, color: Colors.deepPurpleAccent),
                  ),
                ],
              ),
              const SizedBox(height: 40),
              
              // Volume Slider Control
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Row(
                  children: [
                    const Icon(Icons.volume_down_outlined, color: Colors.black54),
                    Expanded(
                      child: Slider(
                        value: _currentVolume,
                        activeColor: Colors.grey[700],
                        inactiveColor: Colors.grey[200],
                        onChanged: (value) {
                          setState(() {
                            _currentVolume = value;
                            _audioPlayer.setVolume(_currentVolume); // Sync physical device volume changes
                          });
                        },
                      ),
                    ),
                    const Icon(Icons.volume_up_outlined, color: Colors.black54),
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
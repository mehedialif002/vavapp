import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

class AudioPage extends StatefulWidget {
  const AudioPage({super.key});

  @override
  State<AudioPage> createState() => _AudioPageState();
}

class _AudioPageState extends State<AudioPage> {
  final player = AudioPlayer();
  bool isPlaying = false;
  double _volume = 1.0;

  @override
  void initState() {
    super.initState();
    player.setAsset('assets/audio/Ekta Chhele একটা ছেলে I Sahana । Modern Bengali song I Bengal Jukebox [bYqPJaq-BdY].mp3');
  }

  @override
  void dispose() {
    player.dispose();
    super.dispose();
  }

  void _seekForward() {
    player.seek(player.position + Duration(seconds: 10));
  }

  void _seekBackward() {
    player.seek(player.position - Duration(seconds: 10));
  }

  void _setVolume(double value) {
    setState(() {
      _volume = value;
    });
    player.setVolume(value);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text('Music Player'),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.deepPurple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Album Art
            Container(
              width: 250,
              height: 250,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: Colors.deepPurple[100],

                boxShadow: [
                  BoxShadow(
                    color: Colors.deepPurple.withOpacity(0.3),
                    blurRadius: 20,
                    spreadRadius: 2,
                  )
                ],
              ),
            ),
            SizedBox(height: 30),

            // Song Info
            Text(
              'Song playing',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple[800],
              ),
            ),
            SizedBox(height: 5),
            Text(
              'app',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[600],
              ),
            ),
            SizedBox(height: 30),

            // Progress Bar
            StreamBuilder<Duration>(
              stream: player.positionStream,
              builder: (context, snapshot) {
                final position = snapshot.data ?? Duration.zero;
                return StreamBuilder<Duration?>(
                  stream: player.durationStream,
                  builder: (context, snapshot) {
                    final duration = snapshot.data ?? Duration(seconds: 1);
                    return Column(
                      children: [
                        SliderTheme(
                          data: SliderThemeData(
                            trackHeight: 4,
                            thumbShape: RoundSliderThumbShape(enabledThumbRadius: 8),
                            overlayShape: RoundSliderOverlayShape(overlayRadius: 14),
                            activeTrackColor: Colors.deepPurple,
                            inactiveTrackColor: Colors.grey[300],
                            thumbColor: Colors.deepPurple,
                          ),
                          child: Slider(
                            value: position.inSeconds.toDouble(),
                            min: 0,
                            max: duration.inSeconds.toDouble(),
                            onChanged: (value) {
                              player.seek(Duration(seconds: value.toInt()));
                            },
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                '${position.inMinutes}:${(position.inSeconds % 60).toString().padLeft(2, '0')}',
                                style: TextStyle(color: Colors.grey[600]),
                              ),
                              Text(
                                '${duration.inMinutes}:${(duration.inSeconds % 60).toString().padLeft(2, '0')}',
                                style: TextStyle(color: Colors.grey[600]),
                              ),
                            ],
                          ),
                        ),
                      ],
                    );
                  },
                );
              },
            ),
            SizedBox(height: 20),

            // Controls
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: Icon(Icons.volume_up),
                  color: Colors.deepPurple,
                  onPressed: () {
                    showModalBottomSheet(
                      context: context,
                      builder: (context) => Container(
                        padding: EdgeInsets.all(20),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text('Volume', style: TextStyle(fontSize: 18)),
                            Slider(
                              value: _volume,
                              min: 0,
                              max: 1,
                              divisions: 10,
                              onChanged: _setVolume,
                              activeColor: Colors.deepPurple,
                              inactiveColor: Colors.grey[300],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
                IconButton(
                  icon: Icon(Icons.replay_10),
                  iconSize: 32,
                  color: Colors.deepPurple,
                  onPressed: _seekBackward,
                ),
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 10),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.deepPurple.withOpacity(0.3),
                        blurRadius: 10,
                        spreadRadius: 2,
                      )
                    ],
                  ),
                  child: IconButton(
                    icon: Icon(
                      isPlaying ? Icons.pause : Icons.play_arrow,
                      size: 36,
                    ),
                    color: Colors.white,
                    onPressed: () {
                      setState(() {
                        if (isPlaying) {
                          player.pause();
                        } else {
                          player.play();
                        }
                        isPlaying = !isPlaying;
                      });
                    },
                    style: IconButton.styleFrom(
                      backgroundColor: Colors.deepPurple,
                      padding: EdgeInsets.all(20),
                    ),
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.forward_10),
                  iconSize: 32,
                  color: Colors.deepPurple,
                  onPressed: _seekForward,
                ),
                IconButton(
                  icon: Icon(Icons.speed),
                  color: Colors.deepPurple,
                  onPressed: () {
                    // Add playback speed control here
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
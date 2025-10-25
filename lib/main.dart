import 'package:flutter/material.dart';
import 'dart:html' as html;

void main() {
  runApp(MyApp());
}

/// Root widget
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Music PWA',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: MusicPlayerPage(),
    );
  }
}

/// Music player page
class MusicPlayerPage extends StatefulWidget {
  @override
  _MusicPlayerPageState createState() => _MusicPlayerPageState();
}

class _MusicPlayerPageState extends State<MusicPlayerPage> {
  final html.AudioElement _audioPlayer = html.AudioElement();
  bool _isPlaying = false;

  /// Play song from web/assets folder
  void _playSong(String path) {
    _audioPlayer.src = path;
    _audioPlayer.play();
    setState(() {
      _isPlaying = true;
    });
  }

  /// Pause current song
  void _pauseSong() {
    _audioPlayer.pause();
    setState(() {
      _isPlaying = false;
    });
  }

  /// Stop current song
  void _stopSong() {
    _audioPlayer.pause();
    _audioPlayer.currentTime = 0;
    setState(() {
      _isPlaying = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("🎵 My Music PWA")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () => _playSong("assets/song1.mp3"),
              child: Text("▶️ Play Song 1"),
            ),
            ElevatedButton(
              onPressed: () => _playSong("assets/song2.mp3"),
              child: Text("▶️ Play Song 2"),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: _pauseSong,
                  child: Text("⏸ Pause"),
                ),
                SizedBox(width: 10),
                ElevatedButton(
                  onPressed: _stopSong,
                  child: Text("⏹ Stop"),
                ),
              ],
            ),
            SizedBox(height: 20),
            Text(
              _isPlaying ? "🎶 Playing..." : "⏹ Stopped",
              style: TextStyle(fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}

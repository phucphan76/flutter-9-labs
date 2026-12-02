import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const XylophoneApp());
}

class XylophoneApp extends StatelessWidget {
  const XylophoneApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Xylophone',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
      ),
      home: const XylophonePage(),
    );
  }
}

class XylophonePage extends StatefulWidget {
  const XylophonePage({super.key});

  @override
  State<XylophonePage> createState() => _XylophonePageState();
}

class _XylophonePageState extends State<XylophonePage> {
  final List<AudioPlayer> _players = List.generate(7, (_) => AudioPlayer());
  int? _activeNote;

  static const List<({Color color, int soundNumber, String label})> _keys = [
    (color: Color(0xFFF44336), soundNumber: 1, label: 'Do (C)'),
    (color: Color(0xFFFF9800), soundNumber: 2, label: 'Re (D)'),
    (color: Color(0xFFFFEB3B), soundNumber: 3, label: 'Mi (E)'),
    (color: Color(0xFF4CAF50), soundNumber: 4, label: 'Fa (F)'),
    (color: Color(0xFF009688), soundNumber: 5, label: 'Sol (G)'),
    (color: Color(0xFF2196F3), soundNumber: 6, label: 'La (A)'),
    (color: Color(0xFF9C27B0), soundNumber: 7, label: 'Si (B)'),
  ];

  @override
  void dispose() {
    for (final player in _players) {
      player.dispose();
    }
    super.dispose();
  }

  Future<void> _playSound(int soundNumber) async {
    setState(() {
      _activeNote = soundNumber;
    });

    final player = _players[soundNumber - 1];
    try {
      await player.stop();
      await player.play(
        AssetSource('note$soundNumber.wav'),
        mode: PlayerMode.lowLatency,
      );
    } catch (_) {
      // Fallback for platforms/tests without native audio backend
    }

    Future<void>.delayed(const Duration(milliseconds: 160), () {
      if (mounted && _activeNote == soundNumber) {
        setState(() {
          _activeNote = null;
        });
      }
    });
  }

  Widget _buildKey({
    required Color color,
    required int soundNumber,
    required String label,
  }) {
    final bool isActive = _activeNote == soundNumber;
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 2.0, horizontal: 4.0),
        child: AnimatedScale(
          scale: isActive ? 0.97 : 1.0,
          duration: const Duration(milliseconds: 100),
          child: TextButton(
            key: ValueKey('xylophone_key_$soundNumber'),
            onPressed: () => _playSound(soundNumber),
            style: TextButton.styleFrom(
              backgroundColor:
                  isActive ? color.withValues(alpha: 0.78) : color,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(28.0),
              ),
              overlayColor: Colors.white.withValues(alpha: 0.25),
            ),
            child: Semantics(
              label: label,
              child: const SizedBox.expand(),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 2.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: _keys
                .map(
                  (keyItem) => _buildKey(
                    color: keyItem.color,
                    soundNumber: keyItem.soundNumber,
                    label: keyItem.label,
                  ),
                )
                .toList(),
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:vaultify/domain/app_routes.dart';
import 'package:vibration/vibration.dart';

class SplashScreen extends StatefulWidget {
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _mainController;
  late AudioPlayer _audioPlayer;

  List<Animation<Offset>> _slideAnimations = [];
  List<Animation<double>> _fadeAnimations = [];
  late Animation<double> _vFontSize;

  final String fullText = "Vaultify";

  @override
  void initState() {
    super.initState();

    _mainController = AnimationController(
      duration: Duration(milliseconds: 1150),
      vsync: this,
    );

    _vFontSize = Tween<double>(begin: 120, end: 42).animate(
      CurvedAnimation(
        parent: _mainController,
        curve: Interval(0.0, 0.18, curve: Curves.easeOut),
      ),
    );

    _audioPlayer = AudioPlayer();

    _playAudioWithVibration();

    final String restText = fullText.substring(1);
    for (int i = 0; i < restText.length; i++) {
      final start = (i + 1) / (restText.length + 2);
      final end = start + 0.2;

      _slideAnimations.add(
        Tween<Offset>(begin: Offset(1.5, 0), end: Offset.zero).animate(
          CurvedAnimation(
            parent: _mainController,
            curve: Interval(start, end, curve: Curves.easeOut),
          ),
        ),
      );

      _fadeAnimations.add(
        Tween<double>(begin: 0, end: 1).animate(
          CurvedAnimation(
            parent: _mainController,
            curve: Interval(start, end, curve: Curves.easeIn),
          ),
        ),
      );
    }

    _mainController.forward().whenComplete(() {
      Future.delayed(Duration(milliseconds: 340), () {
        Navigator.pushReplacementNamed(context, AppRoutes.phone_number_checker);

      });
    });
  }

  void _playAudioWithVibration() async {
    _audioPlayer.play(AssetSource('audio/intro.mp3'));

    final vibrationDurations = [120, 110, 100, 90, 80, 70, 60, 50];
    final vibrationAmplitudes = [255, 230, 200, 170, 140, 110, 80, 60];

    for (int i = 0; i < vibrationDurations.length; i++) {
      if (await Vibration.hasVibrator() ?? false) {
        Vibration.vibrate(
          duration: vibrationDurations[i],
          amplitude: vibrationAmplitudes[i],
        );
      } else {
        HapticFeedback.mediumImpact();
      }

      await Future.delayed(Duration(milliseconds: 80));
    }
  }


  @override
  void dispose() {
    _mainController.dispose();
    _audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final String v = fullText[0];
    final String rest = fullText.substring(1);

    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: AnimatedBuilder(
          animation: _mainController,
          builder: (context, child) {
            List<Widget> characters = [];

            // Animated "V"
            characters.add(
              Text(
                v,
                style: TextStyle(
                  fontSize: _vFontSize.value,
                  fontWeight: FontWeight.w500,
                  color: Colors.black,
                  fontFamily: 'bitcount'
                ),
              ),
            );

            // Remaining letters
            for (int i = 0; i < rest.length; i++) {
              characters.add(
                SlideTransition(
                  position: _slideAnimations[i],
                  child: FadeTransition(
                    opacity: _fadeAnimations[i],
                    child: Text(
                      rest[i],
                      style: TextStyle(
                        fontSize: 42,
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                        fontFamily: 'bitcount'
                      ),
                    ),
                  ),
                ),
              );
            }

            return Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: characters,
            );
          },
        ),
      ),
    );
  }
}

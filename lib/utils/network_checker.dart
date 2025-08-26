import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

Future<bool> checkInternetConnection(BuildContext context) async {
  try {
    final response = await http.get(Uri.parse('https://www.google.com')).timeout(
      Duration(seconds: 5),
    );

    final hasInternet = response.statusCode == 200;

    if (!hasInternet) {
      _showNoInternetAlert(context);
    }

    return hasInternet;
  } catch (_) {
    _showNoInternetAlert(context);
    return false;
  }
}

void _showNoInternetAlert(BuildContext context) {
  final overlay = Overlay.of(context);
  final overlayEntry = OverlayEntry(
    builder: (_) => Positioned(
      top: 0,
      left: 16,
      right: 16,
      child: TopAlert(message: "No internet connection"),
    ),
  );

  overlay.insert(overlayEntry);

  Future.delayed(Duration(seconds: 3), () {
    if (overlayEntry.mounted) overlayEntry.remove();
  });
}




class TopAlert extends StatefulWidget {
  final String message;

  const TopAlert({super.key, required this.message});

  @override
  State<TopAlert> createState() => _TopAlertState();
}

class _TopAlertState extends State<TopAlert> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _offsetAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 300),
    );

    _offsetAnimation = Tween<Offset>(
      begin: Offset(0, -1),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _controller.forward();

    Future.delayed(Duration(seconds: 2), () {
      if (mounted) _controller.reverse();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SlideTransition(
        position: _offsetAnimation,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Material(
            color: Colors.red.shade600,
            elevation: 10,
            borderRadius: BorderRadius.circular(12),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.red.shade600,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                widget.message,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'package:video_player/video_player.dart';

class FullScreenVideo extends StatefulWidget {
  final String videoPath;
  const FullScreenVideo({super.key, required this.videoPath});

  @override
  State<FullScreenVideo> createState() => _FullScreenVideoState();
}

class _FullScreenVideoState extends State<FullScreenVideo> {
  late VideoPlayerController _controller;
  bool _showControls = true;
  bool _isScrubbing = false;
  Duration _position = Duration.zero;
  Duration _duration = Duration.zero;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.file(File(widget.videoPath))
      ..initialize().then((_) {
        setState(() {
          _duration = _controller.value.duration;
        });
        _controller.setLooping(true);
        _controller.pause(); // Don't auto play
        _controller.addListener(() {
          if (!_isScrubbing) {
            setState(() {
              _position = _controller.value.position;
            });
          }
        });
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _togglePlay() {
    setState(() {
      _controller.value.isPlaying ? _controller.pause() : _controller.play();
    });
  }

  void _onVideoTap() {
    setState(() {
      if (_controller.value.isPlaying) {
        _controller.pause();
        _showControls = true;
      } else {
        _controller.play();
        _showControls = false;
      }
    });
  }


  String _format(Duration d) {
    final m = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final s = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return "$m:$s";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: () async {
              if (File(widget.videoPath).existsSync()) {
                await Share.shareXFiles([XFile(widget.videoPath)]);
              }
            },
          ),
        ],
      ),
      body: _controller.value.isInitialized
          ? Column(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: _onVideoTap,
              child: Center(
                child: AspectRatio(
                  aspectRatio: _controller.value.aspectRatio,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      VideoPlayer(_controller),
                      if (_showControls)
                        IconButton(
                          iconSize: 60,
                          icon: const Icon(Icons.play_circle, color: Colors.white),
                          onPressed: _onVideoTap,
                        ),
                    ],
                  ),
                ),
              ),
            ),

          ),
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 10),
                child: Text(
                  _format(_position),
                  style: const TextStyle(color: Colors.white),
                ),
              ),
              Expanded(
                child: Slider(
                  min: 0,
                  max: _duration.inMilliseconds.toDouble(),
                  value: _position.inMilliseconds
                      .clamp(0, _duration.inMilliseconds)
                      .toDouble(),
                  onChanged: (value) {
                    setState(() {
                      _isScrubbing = true;
                      _position =
                          Duration(milliseconds: value.toInt());
                    });
                  },
                  onChangeEnd: (value) {
                    _controller.seekTo(
                        Duration(milliseconds: value.toInt()));
                    _isScrubbing = false;
                  },
                  activeColor: Colors.white,
                  inactiveColor: Colors.grey,
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(right: 10),
                child: Text(
                  _format(_duration),
                  style: const TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
        ],
      )
          : const Center(child: CircularProgressIndicator()),
    );
  }
}

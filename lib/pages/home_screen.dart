import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:vaultify/utils/haptic_helper.dart';
import 'package:vaultify/widgets/tools/audio_bubble.dart';
import 'package:vaultify/widgets/tools/file_bubble.dart';
import 'package:vaultify/widgets/tools/full_screen_image.dart';
import 'package:vaultify/widgets/tools/full_screen_video.dart';
import 'package:vaultify/provider/note_provider.dart';
import 'package:vaultify/widgets/chat_input_box.dart';
import 'package:vaultify/widgets/tools/video_bubble.dart';

class Homepage extends StatefulWidget {
  final bool isMenuOpen;
  const Homepage({super.key, required this.isMenuOpen});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final noteProvider = Provider.of<NoteProvider>(context);
    final currentMessages = noteProvider.currentNote;

    Color getBackgroundColor() {
      if (widget.isMenuOpen && isDark) return const Color(0xFF1e1e1e);
      if (widget.isMenuOpen && !isDark) return const Color(0xFFe0e0e0);
      return Colors.transparent;
    }

    return Scaffold(
      backgroundColor: getBackgroundColor(),
      body: SafeArea(
        child: Column(
          children: [
            ChatInputBox(onSend: noteProvider.addMessageToCurrentNote,isMenuOpen: widget.isMenuOpen,),
            Expanded(
              child: currentMessages.isEmpty
                  ? Center(
                child: Text(
                  "Save yourself with us",
                  style: TextStyle(
                    color: isDark ? Colors.white60 : Colors.black54,
                    fontFamily: 'inter',
                  ),
                ),
              )
                  : ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                itemCount: currentMessages.length,
                itemBuilder: (context, index) {
                  final msg = currentMessages[index];
                  return Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: buildMessageWidget(msg),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildMessageWidget(String message) {
    final path = message.replaceFirst(RegExp(r"\[.*?\]\s*"), '');
    final noteProvider = Provider.of<NoteProvider>(context, listen: false);

    void showOptions() async{
      await HapticHelper.medium();
      _showOptions(message, path);
    }

    // Image
    if (message.startsWith("[Camera]") || message.startsWith("[Gallery]")) {
      return GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => FullScreenImage(imagePath: path),
            ),
          );
        },
        onLongPress: showOptions,
        child: Hero(
          tag: path,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.file(
              File(path),
              width: 180,
              height: 180,
              fit: BoxFit.cover,
            ),
          ),
        ),
      );
    }


    if (message.startsWith("[File]") &&
        (path.endsWith(".mp4") || path.endsWith(".mov"))) {
      return GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => FullScreenVideo(videoPath: path),
            ),
          );
        },
        onLongPress: () => _showOptions(message, path),
        child: Stack(
          alignment: Alignment.center,
          children: [
            AspectRatio(
              aspectRatio: 16 / 9,
              child: VideoPlayerPreview(path),
            ),
            const Icon(Icons.play_circle, size: 40, color: Colors.white),
          ],
        ),
      )
      ;
    }





    if (message.startsWith("[File]") &&
        (path.endsWith(".mp3") || path.endsWith(".m4a"))) {
      return GestureDetector(
        onLongPress: showOptions,
        child: AudioBubble(audioPath: path),
      );
    }

    // 📄 Documents/PDFs
    if (message.startsWith("[File]")) {
      return GestureDetector(
        onLongPress: showOptions,
        child: FileBubble(filePath: path),
      );
    }

    // 📝 Text Message
    return GestureDetector(
      onLongPress: () => _showOptions(message, message),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Theme.of(context).brightness == Brightness.dark
              ? Colors.grey[800]
              : Colors.grey[200],
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          message,
          style: TextStyle(
            color: Theme.of(context).brightness == Brightness.dark
                ? Colors.white
                : Colors.black87,
            fontSize: 15,
            fontFamily: 'inter',
          ),
        ),
      ),
    );
  }

  void _showOptions(String fullMessage, String valueToCopyOrShare) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.copy),
              title: const Text("Copy"),
              onTap: () async {
                await Clipboard.setData(ClipboardData(text: valueToCopyOrShare));
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Copied to clipboard")),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.share),
              title: const Text("Share"),
              onTap: () async {
                Navigator.pop(context);
                if (File(valueToCopyOrShare).existsSync()) {
                  await Share.shareXFiles([XFile(valueToCopyOrShare)]);
                } else {
                  await Share.share(valueToCopyOrShare);
                }
              },
            ),
            ListTile(
              leading: const Icon(Icons.delete, color: Colors.red),
              title: const Text("Delete", style: TextStyle(color: Colors.red)),
              onTap: () {
                Provider.of<NoteProvider>(context, listen: false)
                    .removeMessageFromCurrentNote(fullMessage);
                Navigator.pop(context);
              },
            ),
          ],
        );
      },
    );
  }
}

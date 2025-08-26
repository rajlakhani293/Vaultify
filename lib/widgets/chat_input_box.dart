import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:image_picker/image_picker.dart';
import 'package:file_picker/file_picker.dart';
import 'package:vaultify/utils/haptic_helper.dart';
import 'package:vaultify/widgets/tools/handle_add_card.dart';

class ChatInputBox extends StatefulWidget {
  final Function(String) onSend;
  final bool isMenuOpen;
  const ChatInputBox({
    super.key,
    required this.onSend,
    required this.isMenuOpen,
  });

  @override
  State<ChatInputBox> createState() => _ChatInputBoxState();
}

class _ChatInputBoxState extends State<ChatInputBox> {
  final TextEditingController _controller = TextEditingController();
  final ImagePicker _picker = ImagePicker();
  bool _hasText = false;

  @override
  void initState() {
    super.initState();
    _controller.addListener(() {
      setState(() {
        _hasText = _controller.text.trim().isNotEmpty;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    Color getBackgroundColor() {
      if (widget.isMenuOpen && isDark) return const Color(0xFF1e1e1e);
      if (widget.isMenuOpen && !isDark) return const Color(0xFFe0e0e0);
      if (isDark) return Color(0xFF1e1e1e);
      if (!isDark) return Colors.white;
      return Colors.transparent;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: getBackgroundColor(),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(18),
          bottomRight: Radius.circular(18),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Text Input
          TextField(
            controller: _controller,
            minLines: 1,
            maxLines: null,
            keyboardType: TextInputType.multiline,
            decoration: const InputDecoration(
              hintText: "Ask anything...",
              border: InputBorder.none,
              isCollapsed: true,
              contentPadding: EdgeInsets.symmetric(horizontal: 4),
            ),
            style: TextStyle(
              color: isDark ? Colors.white : Colors.black,
              fontSize: 16,
              fontFamily: 'inter',
            ),
          ),

          const SizedBox(height: 4),

          // Action Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                icon: const Icon(Icons.add),
                onPressed: _showMediaOptions,
              ),

              // Send icon
              IconButton(
                icon: Icon(
                  Icons.send_rounded,
                  color: _hasText ? Colors.blue : Colors.grey,
                ),
                onPressed: _hasText
                    ? () {
                        final text = _controller.text.trim();
                        widget.onSend(text);
                        _controller.clear();
                      }
                    : null,
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showMediaOptions() async{
    await HapticHelper.medium();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    showModalBottomSheet(
      context: context,
      backgroundColor: isDark ? Color(0XFF212121) : const Color(0xFFF5F5F5),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _mediaOption(
                icon: FontAwesomeIcons.camera,
                label: "Camera",
                onTap: _pickFromCamera,
              ),
              _mediaOption(
                icon: FontAwesomeIcons.image,
                label: "Photos",
                onTap: _pickFromGallery,
              ),
              _mediaOption(
                icon: FontAwesomeIcons.folder,
                label: "Files",
                onTap: _pickFromFiles,
              ),
              // _mediaOption(
              //   icon: FontAwesomeIcons.creditCard,
              //   label: "Add Card",
              //   onTap: () => showAddCardDialog(context),
              // ),
            ],
          ),
        );
      },
    );
  }

  Widget _mediaOption({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return GestureDetector(
      onTap: () {
        Navigator.of(context).pop();
        onTap();
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF414141) : const Color(0xFFE0E0E0),
              borderRadius: BorderRadius.circular(16),
            ),
            padding: const EdgeInsets.all(16),
            child: FaIcon(
              icon,
              size: 22,
              color: isDark ? Colors.grey[300] : Colors.black87,
            ),
          ),
          const SizedBox(height: 8),
          Text(label),
        ],
      ),
    );
  }

  Future<void> _pickFromCamera() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.camera);
    if (image != null) {
      widget.onSend("[Camera] ${image.path}");
    }
  }

  Future<void> _pickFromGallery() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      widget.onSend("[Gallery] ${image.path}");
    }
  }

  Future<void> _pickFromFiles() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles();
    if (result != null && result.files.single.path != null) {
      widget.onSend("[File] ${result.files.single.path!}");
    }
  }
}

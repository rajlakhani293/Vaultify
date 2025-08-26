import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:vaultify/provider/note_provider.dart';

void showNoteContextMenu(BuildContext context, int index) {
  final provider = Provider.of<NoteProvider>(context, listen: false);
  final note = provider.notes[index];
  final preview = note.messages.take(2).join('\n');

  showDialog(
    context: context,
    barrierColor: Colors.black38,
    builder: (context) {
      return Dialog(
        insetPadding: const EdgeInsets.symmetric(horizontal: 40, vertical: 200),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                preview.isEmpty ? '(Empty Note)' : preview,
                style: const TextStyle(fontSize: 15),
              ),
            ),
            const Divider(height: 1),

            _buildDialogOption(
              icon: Icons.share,
              text: 'Share Chat',
              onTap: () {
                Navigator.pop(context);
                _shareNote(context, index);
              },
            ),
            _buildDialogOption(
              icon: Icons.edit,
              text: 'Rename',
              onTap: () {
                Navigator.pop(context);
                _showRenameDialog(context, index, note.title);
              },
            ),
            _buildDialogOption(
              icon: Icons.delete,
              text: 'Delete',
              iconColor: Colors.red,
              textColor: Colors.red,
              onTap: () {
                Navigator.pop(context);
                provider.deleteNoteAt(index);
              },
            ),
          ],
        ),
      );
    },
  );
}

Widget _buildDialogOption({
  required IconData icon,
  required String text,
  required VoidCallback onTap,
  Color iconColor = Colors.black87,
  Color textColor = Colors.black87,
}) {
  return ListTile(
    leading: Icon(icon, color: iconColor),
    title: Text(
      text,
      style: TextStyle(color: textColor, fontWeight: FontWeight.w500),
    ),
    onTap: onTap,
  );
}

void _showRenameDialog(BuildContext context, int index, String oldTitle) {
  final provider = Provider.of<NoteProvider>(context, listen: false);
  final controller = TextEditingController(text: oldTitle);

  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text('Rename Note'),
      content: TextField(
        controller: controller,
        autofocus: true,
        decoration: const InputDecoration(hintText: 'New title'),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        TextButton(
          onPressed: () {
            final newTitle = controller.text.trim();
            if (newTitle.isNotEmpty) {
              provider.renameNoteTitle(index, newTitle);
            }
            Navigator.pop(context);
          },
          child: const Text('Rename'),
        ),
      ],
    ),
  );
}

void _shareNote(BuildContext context, int index) {
  final provider = Provider.of<NoteProvider>(context, listen: false);
  final text = provider.notes[index].messages.join('\n');
  Share.share(text);
}

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:open_filex/open_filex.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class FileBubble extends StatelessWidget {
  final String filePath;
  const FileBubble({super.key, required this.filePath});

  bool isPDF(String path) => path.toLowerCase().endsWith('.pdf');

  @override
  Widget build(BuildContext context) {
    final fileName = filePath.split('/').last;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final fileExists = File(filePath).existsSync();

    return GestureDetector(
      onTap: () {
        if (!fileExists) return;

        if (isPDF(filePath)) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => PDFViewerScreen(path: filePath),
            ),
          );
        } else {
          OpenFilex.open(filePath);
        }
      },
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isDark ? Colors.grey[800] : Colors.grey[200],
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(
              isPDF(filePath) ? Icons.picture_as_pdf : Icons.insert_drive_file,
              color: isPDF(filePath) ? Colors.red : Colors.blue,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                fileExists ? fileName : "File not found ❌",
                style: TextStyle(
                  fontSize: 14,
                  fontFamily: 'inter',
                  color: isDark ? Colors.white70 : Colors.black87,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}


class PDFViewerScreen extends StatelessWidget {
  final String path;
  const PDFViewerScreen({super.key, required this.path});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final file = File(path);

    return Scaffold(
      appBar: AppBar(
        title: Text(file.path.split('/').last),
        backgroundColor: isDark ? Colors.black : Colors.white,
        foregroundColor: isDark ? Colors.white : Colors.black,
      ),
      body: SfPdfViewer.file(file),
    );
  }
}


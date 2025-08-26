import 'package:flutter/material.dart';

class SheetDetailPage extends StatelessWidget {
  final String title;
  const SheetDetailPage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Material(
      color: Colors.transparent,
      child: FractionallySizedBox(

        child: Container(
          decoration: BoxDecoration(
            color: isDark ? const Color(0XFF171b1c) : const Color(0xFFf3f2f8),
            borderRadius: const BorderRadius.vertical(top: Radius.circular(10)),
          ),
          child: Column(
            children: [
              // Top bar with title and back button
              Container(
                padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
                decoration: BoxDecoration(
                  color: isDark ? const Color(0XFF2d2d2f) : Colors.white,
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(10)),
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Center(
                      child: Text(
                        title,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'inter',
                        ),
                      ),
                    ),
                    Positioned(
                      left: 0,
                      child: IconButton(
                        icon: Icon(
                          Icons.arrow_back_ios_new_outlined,
                          color: isDark ? Colors.grey : Colors.black,
                          size: 20,
                        ),
                        onPressed: () => Navigator.of(context).pop(),
                        padding: EdgeInsets.zero,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 10),

              // Dynamic content
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: _getContentForTitle(title, isDark),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _getContentForTitle(String title, bool isDark) {
    switch (title) {
      case "Help Center":
        return _helpCenterContent(isDark);
      case "Terms of Use":
        return _termsContent(isDark);
      case "Privacy Policy":
        return _privacyContent(isDark);
      default:
        return Center(
          child: Text(
            'No content available for "$title"',
            style: TextStyle(
              color: isDark ? Colors.white54 : Colors.black54,
              fontSize: 14,
            ),
          ),
        );
    }
  }

  Widget _helpCenterContent(bool isDark) {
    return ListView(
      children: const [
        Text(
          "Help Center",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 10),
        Text(
          "Here you can find FAQs, support articles, and contact info. "
              "If you need help using the app, start here.",
        ),
      ],
    );
  }

  Widget _termsContent(bool isDark) {
    return ListView(
      children: const [
        Text(
          "Terms of Use",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 10),
        Text(
          "By using this app, you agree to the following terms. Please read carefully before proceeding.",
        ),
      ],
    );
  }

  Widget _privacyContent(bool isDark) {
    return ListView(
      children: const [
        Text(
          "Privacy Policy",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 10),
        Text(
          "We respect your privacy. This section explains what data we collect and how we use it.",
        ),
      ],
    );
  }
}

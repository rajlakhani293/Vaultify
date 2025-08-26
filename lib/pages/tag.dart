import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:vaultify/domain/app_routes.dart';
import 'package:vaultify/pages/tag_tools/password_manager_page.dart';
import 'package:vaultify/utils/haptic_helper.dart';

class Tag extends StatelessWidget {
  final bool isMenuOpen;
  const Tag({super.key, required this.isMenuOpen});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    Color getBackgroundColor() {
      if (isMenuOpen && isDark) {
        return const Color(0xFF1e1e1e);
      } else if (isMenuOpen && !isDark) {
        return const Color(0xFFe0e0e0);
      }
      else if (!isDark) {
        return const Color(0xFFeff3f4);
      }else if (isDark) {
        return const Color(0xFF202125);
      }
      else {
        return Colors.transparent;
      }
    }

    return Scaffold(
      backgroundColor: getBackgroundColor(),
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 12),
            _buildOptionBox(
              context,
              "Add Card",
              Icons.credit_card,
              onTap: () async  {
                await HapticHelper.medium();
                Navigator.pushNamed(context, AppRoutes.card_option_screen);
              },
            ),
            SizedBox(height: 10),
            _buildOptionBox(
              context,
              "Add Password",
              Icons.lock,
              onTap: () async{
                await HapticHelper.medium();
                Navigator.pushNamed(context, AppRoutes.password_manager_screen);

              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOptionBox(
    BuildContext context,
    String title,
    IconData icon, {
    required VoidCallback onTap,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: isDark ? Color(0XFF33373a) : Color(0XFFffffff),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            Icon(icon, size: 28, color: isDark ? Colors.white : Colors.black),
            const SizedBox(width: 16),
            Text(
              title,
              style: TextStyle(
                fontSize: 18,
                color: isDark ? Colors.white : Colors.black,
                fontWeight: FontWeight.w600,
                fontFamily: 'inter'
              ),
            ),
          ],
        ),
      ),
    );
  }
}

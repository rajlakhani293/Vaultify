import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class SideMenuTile extends StatelessWidget {
  final String title;
  final IconData icon;
  final VoidCallback onTap;
  final bool isSelected;

  const SideMenuTile({
    super.key,
    required this.title,
    required this.icon,
    required this.onTap,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final backgroundColor = isSelected
        ? (isDark ? const Color(0xFF222222) : const Color(0xFFeeeef0))
        : Colors.transparent;

    return SizedBox(
      height: 45,
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(10),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: backgroundColor,
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(10),
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Row(
                children: [
                  FaIcon(
                    icon,
                    size: 22,
                    color: isDark ? Colors.white : const Color(0xFF1e1e1e),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'inter',
                      color: isDark ? Colors.white : const Color(0xFF1e1e1e),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );

  }
}

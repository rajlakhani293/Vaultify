import 'package:flutter/material.dart';

class HistoryTile extends StatelessWidget {
  final String title;
  final VoidCallback onTap;
  final VoidCallback onLongPress;
  final bool isSelected;
  final bool isSearchFocused;

  const HistoryTile({
    super.key,
    required this.title,
    required this.onTap,
    required this.onLongPress,
    required this.isSelected,
    required this.isSearchFocused,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final backgroundColor = isSearchFocused
        ? Colors.transparent
        : (isSelected
        ? (isDark ? const Color(0xFF222222) : const Color(0xFFeeeef0))
        : Colors.transparent);


    return SizedBox(
      height: 38,
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(10),
        child: Container(
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(10),
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(10),
            onTap: onTap,
            onLongPress: onLongPress,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 17,
                    fontFamily: 'inter',
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

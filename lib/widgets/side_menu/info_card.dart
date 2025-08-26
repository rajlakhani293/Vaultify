import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class InfoCard extends StatelessWidget {
  final String name;

  const InfoCard({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      height: 65,
      color: isDark
          ? Colors.grey.withOpacity(0.15)
          : Colors.grey.withOpacity(0.15),
      padding: const EdgeInsets.only(bottom: 8, top: 4),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: isDark ? Colors.black : Colors.grey.withOpacity(0.3),
          child: FaIcon(
            FontAwesomeIcons.user,
            size: 18,
            color: isDark ? Colors.white : Colors.black,
          ),
        ),
        title: Text(
          name,
          style: const TextStyle(
            fontFamily: 'inter',
            fontSize: 17,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

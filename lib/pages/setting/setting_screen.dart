import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:vaultify/domain/cubits/themecubit.dart';
import 'package:vaultify/domain/cubits/themestates.dart';
import 'package:vaultify/pages/app/sheet_detail_page .dart';

class SettingBottomSheet extends StatelessWidget {
  const SettingBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return FractionallySizedBox(
      heightFactor: 0.95,
      child: Container(
        decoration: BoxDecoration(
          color: isDark ? Color(0XFF171b1c) : const Color(0xFFf3f2f8),
          borderRadius: const BorderRadius.vertical(top: Radius.circular(10)),
        ),

        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                color: isDark ? Color(0XFF2d2d2f) : Colors.white,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(10),
                ),
              ),

              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    const Center(
                      child: Text(
                        'Settings',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'inter',
                        ),
                      ),
                    ),
                    Positioned(
                      right: 15,
                      width: 22,
                      height: 22,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(25),
                        child: Container(
                          decoration: BoxDecoration(
                            color: isDark
                                ? Color(0XFF4d4c51)
                                : Color(0XFFd9d8de),
                            borderRadius: BorderRadius.circular(25),
                          ),
                          child: IconButton(
                            icon: Icon(
                              Icons.close,
                              color: isDark ? Colors.grey : Colors.black,
                              size: 16,
                            ),
                            onPressed: () => Navigator.pop(context),
                            padding: EdgeInsets.zero,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 14),
                    _sectionTitle("ACCOUNT", isDark),
                    Container(
                      decoration: BoxDecoration(
                        color: isDark ? Color(0XFF262728) : Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: Colors.transparent),
                      ),
                      child: Column(
                        children: [
                          _accountTile(
                            context,
                            Icons.perm_identity,
                            "First Name",
                            "Raj",
                          ),
                          _divider(isDark),
                          _accountTile(
                            context,
                            Icons.person_rounded,
                            "Last Name",
                            "Lakhani",
                          ),
                          _divider(isDark),
                          _accountTile(
                            context,
                            Icons.email_outlined,
                            "Email",
                            "lakhaniraj293@gmail.com",
                          ),
                          _divider(isDark),
                          _accountTile(
                            context,
                            Icons.phone_android_rounded,
                            "Phone number",
                            "+917990566629",
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    _sectionTitle("APP", isDark),
                    Container(
                      decoration: BoxDecoration(
                        color: isDark ? const Color(0XFF262728) : Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: Colors.transparent),
                      ),
                      child: Column(
                        children: [
                          const ThemeSwitcherTile(),
                          _divider(isDark),
                          _accountTile(
                            context,
                            Icons.info_outline,
                            "Help Center",
                          ),
                          _divider(isDark),
                          _accountTile(
                            context,
                            Icons.book_outlined,
                            "Terms of Use",
                          ),
                          _divider(isDark),
                          _accountTile(
                            context,
                            Icons.lock_outline,
                            "Privacy Policy",
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    InkWell(
                      onTap: () => _showLogoutConfirmation(context),
                      child: Container(
                        decoration: BoxDecoration(
                          color: isDark
                              ? const Color(0XFF262728)
                              : Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: Colors.transparent),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 15,
                            vertical: 9,
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              FaIcon(
                                Icons.logout_sharp,
                                color: isDark ? Colors.white : Colors.black,
                                size: 22,
                              ),
                              const SizedBox(width: 16),
                              const Expanded(
                                child: Text(
                                  'Log out',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontFamily: 'opensans',
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(String title, bool isDark) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 14,
          color: isDark ? Colors.grey : Colors.black,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _divider(bool isDark) {
    return Padding(
      padding: const EdgeInsets.only(left: 50),
      child: Divider(
        height: 0.5,
        thickness: 0.85,
        color: isDark ? Colors.grey.shade700 : Colors.grey.shade300,
      ),
    );
  }

  Widget _accountTile(
    BuildContext context,
    IconData icon,
    String title, [
    String? trailing,
  ]) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return InkWell(
      onTap: trailing == null
          ? () => _showRightToLeftBottomSheet(context, title)
          : null,

      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 9),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            FaIcon(icon, color: isDark ? Colors.white : Colors.black, size: 22),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(fontSize: 16, fontFamily: 'opensans'),
              ),
            ),
            if (trailing != null)
              Text(
                trailing,
                style: const TextStyle(
                  fontSize: 15,
                  color: Colors.grey,
                  fontFamily: 'inter',
                  fontWeight: FontWeight.bold,
                ),
              )
            else
              const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
          ],
        ),
      ),
    );
  }

  void _showRightToLeftBottomSheet(BuildContext context, String title) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: "Dismiss",
      transitionDuration: const Duration(milliseconds: 350),
      pageBuilder: (context, anim1, anim2) {
        return Align(
          alignment: Alignment.bottomCenter,
          child: FractionallySizedBox(
            heightFactor: 0.95, // Match same height
            child: SheetDetailPage(title: title),
          ),
        );
      },
      transitionBuilder: (context, anim1, anim2, child) {
        final curvedValue = Curves.easeInOut.transform(anim1.value);
        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(1, 0), // Right to left
            end: Offset.zero,
          ).animate(CurvedAnimation(parent: anim1, curve: Curves.easeInOut)),
          child: child,
        );
      },
    );
  }

  void _showLogoutConfirmation(BuildContext context) {
    showCupertinoDialog(
      context: context,
      builder: (context) {
        return CupertinoAlertDialog(
          title: Text("Are you Sure?"),
          actions: [
            CupertinoDialogAction(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text(
                "Cancel",
                style: TextStyle(
                  fontFamily: 'inter',
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),
            ),
            CupertinoDialogAction(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text(
                "Yes",
                style: TextStyle(
                  fontFamily: 'inter',
                  fontWeight: FontWeight.bold,
                  color: Colors.red,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class ThemeSwitcherTile extends StatefulWidget {
  const ThemeSwitcherTile({super.key});

  @override
  State<ThemeSwitcherTile> createState() => _ThemeSwitcherTileState();
}

class _ThemeSwitcherTileState extends State<ThemeSwitcherTile> {
  late String _selectedTheme;
  final List<String> _themes = ["System", "Dark", "Light"];

  IconData _getThemeIcon(String theme) {
    switch (theme) {
      case "Dark":
        return FontAwesomeIcons.moon;
      case "Light":
        return FontAwesomeIcons.sun;
      case "System":
      default:
        return FontAwesomeIcons.earthAmericas;
    }
  }

  @override
  void initState() {
    super.initState();
    final themeState = context.read<ThemeCubit>().state;
    if (themeState is DarkThemeStates) {
      _selectedTheme = "Dark";
    } else if (themeState is LightThemeStates) {
      _selectedTheme = "Light";
    } else {
      _selectedTheme = "System";
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Row(
        children: [
          FaIcon(
            _getThemeIcon(_selectedTheme),
            color: isDark ? Colors.white : Colors.black,
            size: 20,
          ),
          const SizedBox(width: 16),
          const Expanded(
            child: Text(
              "App Theme",
              style: TextStyle(fontSize: 16, fontFamily: 'opensans'),
            ),
          ),
          DropdownButton<String>(
            value: _selectedTheme,
            underline: Container(),
            style: TextStyle(
              fontSize: 15,
              color: isDark ? Colors.white : Colors.black87,
              fontFamily: 'inter',
              fontWeight: FontWeight.bold,
            ),
            icon: Icon(
              Icons.arrow_drop_down,
              color: isDark ? Colors.white54 : Colors.grey,
            ),
            dropdownColor: isDark ? Colors.grey[900] : Colors.white,
            borderRadius: BorderRadius.circular(10),
            onChanged: (value) {
              if (value == null || value == _selectedTheme) return;

              setState(() => _selectedTheme = value);
              final themeCubit = context.read<ThemeCubit>();

              switch (value) {
                case "Dark":
                  themeCubit.setDarkTheme();
                  break;
                case "Light":
                  themeCubit.setLightTheme();
                  break;
                case "System":
                default:
                  themeCubit.setLightTheme();
                  break;
              }
            },
            selectedItemBuilder: (BuildContext context) {
              return _themes.map((theme) {
                return Row(children: [Text(theme)]);
              }).toList();
            },
            items: _themes.map((theme) {
              final isSelected = _selectedTheme == theme;
              return DropdownMenuItem<String>(
                value: theme,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    isSelected
                        ? const Icon(Icons.check, size: 16, color: Colors.green)
                        : const SizedBox(width: 16),
                    const SizedBox(width: 10),
                    Text(theme),
                  ],
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:vaultify/components/side_menu.dart';
import 'package:vaultify/pages/home_screen.dart';
import 'package:vaultify/pages/tag.dart';
import 'package:vaultify/utils/haptic_helper.dart';

class UpperNavigationBar extends StatefulWidget {
  const UpperNavigationBar({super.key});

  @override
  State<UpperNavigationBar> createState() => _UpperNavigationBarState();
}

class _UpperNavigationBarState extends State<UpperNavigationBar> {
  bool _isMenuOpen = false;
  bool _isFullWidthMenu = false;


  void _toggleMenu() async{
    await HapticHelper.medium();
    setState(() {
      _isMenuOpen = !_isMenuOpen;
    });

  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: isDark ? Colors.black : Colors.white,
        body: Stack(
          children: [
            AnimatedPositioned(
              duration: const Duration(milliseconds: 300),
              left: _isMenuOpen ? 0 : -305,
              right: _isFullWidthMenu ? 0 : null,
              top: 0,
              bottom: 0,
              child: Builder(
                builder: (innerContext) {
                  return SideMenu(
                    onTileTap: _toggleMenu,
                    onNoteSelected: () {
                      final tabController = DefaultTabController.of(innerContext);
                      if (tabController != null && tabController.index != 0) {
                        tabController.animateTo(0);
                      }
                    },
                    onExpandWidthChange: (isExpanded) {
                      setState(() {
                        _isFullWidthMenu = isExpanded;
                      });
                    },
                  );
                },
              ),
            ),

            AnimatedPositioned(
              duration: const Duration(milliseconds: 300),
              left: _isMenuOpen ? (_isFullWidthMenu ? MediaQuery.of(context).size.width : 305) : 0,
              right: _isMenuOpen ? (_isFullWidthMenu ? -MediaQuery.of(context).size.width : -305) : 0,
              top: 0,
              bottom: 0,
              child: GestureDetector(
                onTap: () {
                  if (_isMenuOpen) _toggleMenu();
                },
                child: AbsorbPointer(
                  absorbing: _isMenuOpen,
                  child: Material(
                    elevation: 8,
                    child: Scaffold(
                      backgroundColor: _isMenuOpen
                          ? (isDark ? Color(0xFF1e1e1e) : Color(0xFFe0e0e0))
                          : Colors.transparent,

                      appBar: AppBar(
                        backgroundColor: isDark
                            ? Color(0XFF1e1e1e)
                            : Color(0XFFeff3f4),
                        leading: IconButton(
                          icon: FaIcon(_isMenuOpen ?  FontAwesomeIcons.xmark : FontAwesomeIcons.bars),
                          onPressed: _toggleMenu,
                        ),
                        title: const Text(
                          'Dashboard',
                          style: TextStyle(
                            fontFamily: 'inter',
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        centerTitle: true,
                      ),
                      body: Column(
                        children: [
                          Container(
                            // color: Colors.grey.shade200,
                            height: 60,
                            child: TabBar(
                              tabs: [
                                Tab(
                                  icon: FaIcon(
                                    FontAwesomeIcons.home,
                                    size: 17,
                                    color: isDark ? Colors.white : Colors.black,
                                  ),
                                  text: 'Home',
                                ),
                                Tab(
                                  icon: FaIcon(
                                    FontAwesomeIcons.tags,
                                    size: 17,
                                    color: isDark ? Colors.white : Colors.black,
                                  ),
                                  text: 'Tag',
                                ),
                              ],
                              labelStyle: TextStyle(
                                fontSize: 11,
                                fontFamily: 'inter',
                                fontWeight: FontWeight.w600,
                              ),
                              unselectedLabelStyle: TextStyle(
                                fontFamily: 'inter',
                                fontWeight: FontWeight.w500,
                                fontSize: 10,
                              ),
                              labelColor: isDark ? Colors.white : Colors.black,
                              unselectedLabelColor: isDark
                                  ? Colors.white.withOpacity(0.8)
                                  : Colors.black.withOpacity(0.7),
                              indicatorColor: isDark
                                  ? Colors.white
                                  : Colors.black,
                            ),
                          ),
                          Expanded(
                            child: TabBarView(
                              children: [
                                Homepage(isMenuOpen: _isMenuOpen),
                                Tag(isMenuOpen: _isMenuOpen),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

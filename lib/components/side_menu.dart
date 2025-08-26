import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:vaultify/domain/app_routes.dart';
import 'package:vaultify/pages/setting/setting_screen.dart';
import 'package:vaultify/provider/note_provider.dart';
import 'package:vaultify/utils/haptic_helper.dart';
import 'package:vaultify/widgets/side_menu/history_tile.dart';
import 'package:vaultify/widgets/side_menu/info_card.dart';
import 'package:vaultify/widgets/side_menu/side_menu_tile.dart';
import 'package:vaultify/widgets/side_menu/history_context_options.dart';

class SideMenu extends StatefulWidget {
  final Function() onTileTap;
  final VoidCallback onNoteSelected;
  final ValueChanged<bool> onExpandWidthChange;

  const SideMenu({
    super.key,
    required this.onTileTap,
    required this.onNoteSelected,
    required this.onExpandWidthChange,
  });

  @override
  State<SideMenu> createState() => _SideMenuState();
}

class _SideMenuState extends State<SideMenu> {
  final FocusNode _searchFocusNode = FocusNode();
  bool _isSearchFocused = false;

  final TextEditingController _searchController = TextEditingController();
  List<int> _searchResults = [];

  @override
  void initState() {
    super.initState();
    _searchFocusNode.addListener(() {
      setState(() {
        _isSearchFocused = _searchFocusNode.hasFocus;
      });
      widget.onExpandWidthChange(_searchFocusNode.hasFocus);
    });

    _searchController.addListener(_onSearchTextChanged);
  }

  void _onSearchTextChanged() {
    final query = _searchController.text.trim().toLowerCase();
    final provider = Provider.of<NoteProvider>(context, listen: false);

    if (query.isEmpty) {
      setState(() {
        _searchResults.clear();
      });
      return;
    }

    final matchedIndices = <int>[];
    for (int i = 0; i < provider.notes.length; i++) {
      final title = provider.getNoteTitle(i).toLowerCase();
      if (title.contains(query)) {
        matchedIndices.add(i);
      }
    }

    setState(() {
      _searchResults = matchedIndices;
    });
  }

  @override
  void dispose() {
    _searchFocusNode.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final provider = Provider.of<NoteProvider>(context);
    final selectedIndex = provider.selectedIndex;
    final currentNote = provider.currentNote;

    final isVaultifyActive = currentNote.isEmpty;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      width: _isSearchFocused ? MediaQuery.of(context).size.width : 305,
      height: double.infinity,
      color: Theme.of(context).scaffoldBackgroundColor,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 50,
              padding:  EdgeInsets.only(left: 16,right: _isSearchFocused ? 2 : 16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 40,
                      child: CupertinoSearchTextField(
                        controller: _searchController,
                        focusNode: _searchFocusNode,
                        placeholder: 'Search...',
                        placeholderStyle: const TextStyle(color: Colors.grey),
                        style: TextStyle(
                          color: isDark ? Colors.grey : Colors.black,
                          fontSize: 16,
                          fontFamily: 'inter',
                          fontWeight: FontWeight.w500,
                        ),
                        prefixIcon: Icon(
                          Icons.search,
                          color: isDark ? Colors.grey : Colors.black,
                          size: 22,
                        ),
                        decoration: BoxDecoration(
                          color: isDark
                              ? const Color(0Xff222222)
                              : const Color(0xffeeeef0),
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                  ),
                  if (_isSearchFocused)
                    TextButton(
                      onPressed: () {
                        _searchController.clear();
                        _searchFocusNode.unfocus();
                      },
                      child: Text('Cancel',style: TextStyle(fontFamily: 'inter',fontSize: 16),),
                    ),
                ],
              ),
            ),

            const SizedBox(height: 10),

            AnimatedSlide(
              duration: const Duration(milliseconds: 300),
              offset: _isSearchFocused ? const Offset(0, -0.2) : Offset.zero,
              child: AnimatedOpacity(
                duration: const Duration(milliseconds: 300),
                opacity: _isSearchFocused ? 0.0 : 1.0,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Column(
                    children: [
                      SideMenuTile(
                        title: 'Vaultify',
                        icon: Icons.shield,
                        isSelected: isVaultifyActive,
                        onTap: () {
                          provider.createNewNoteIfCurrentHasContent();
                          widget.onTileTap();
                          widget.onNoteSelected();
                        },
                      ),
                      SideMenuTile(
                        title: 'Library',
                        icon: Icons.photo_library_outlined,
                        isSelected: false,
                        onTap: () async {
                          await HapticHelper.medium();
                          Navigator.pushNamed(
                            context,
                            AppRoutes.library_screen,
                          );
                          widget.onTileTap();
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 15),

            Expanded(
              child: AnimatedSlide(
                offset: _isSearchFocused ? const Offset(0, -0.18) : Offset.zero,
                duration: const Duration(milliseconds: 300),
                child: ListView.separated(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  itemCount: _isSearchFocused && _searchController.text.isNotEmpty
                      ? _searchResults.length
                      : provider.notes.length,

                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 3),
                  itemBuilder: (context, index) {
                    final actualIndex = _isSearchFocused && _searchController.text.isNotEmpty
                        ? _searchResults[index]
                        : index;

                    final title = provider.getNoteTitle(actualIndex);

                    if (title.isEmpty) return const SizedBox();

                    final isSelected = selectedIndex == actualIndex && currentNote.isNotEmpty;

                    return HistoryTile(
                      title: title,
                      isSelected: isSelected,
                      isSearchFocused: _isSearchFocused,
                      onTap: () async {
                        await HapticHelper.medium();
                        provider.selectNote(actualIndex);
                        widget.onTileTap();
                        widget.onNoteSelected();
                      },
                      onLongPress: () {
                        HapticFeedback.heavyImpact();
                        showNoteContextMenu(context, actualIndex);
                      },
                    );
                  },

                ),
              ),
            ),

            const SizedBox(height: 10),

            /// InfoCard Slide Down
            AnimatedSlide(
              offset: _isSearchFocused ? const Offset(0, 0.5) : Offset.zero,
              duration: const Duration(milliseconds: 300),
              child: AnimatedOpacity(
                opacity: _isSearchFocused ? 0.0 : 1.0,
                duration: const Duration(milliseconds: 300),
                child: GestureDetector(
                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(25),
                        ),
                      ),
                      builder: (context) => const SettingBottomSheet(),
                    );
                  },
                  child: const InfoCard(name: 'Raj Lakhani'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

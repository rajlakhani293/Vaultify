import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';
import 'package:vaultify/pages/tag_tools/password_sheet.dart';
import 'package:vaultify/pages/tag_tools/show_edit_password_sheet.dart';

class PasswordManagerPage extends StatefulWidget {
  const PasswordManagerPage({super.key});

  @override
  State<PasswordManagerPage> createState() => _PasswordManagerPageState();
}

class _PasswordManagerPageState extends State<PasswordManagerPage> {
  List<Map<String, String>> savedPasswords = [];


  void _addNewPassword() {
    showAddPasswordSheet(context, (site, username, password, note) {
      setState(() {
        savedPasswords.add({
          "site": site,
          "username": username,
          "password": password,
          "note": note,
        });
      });
    });
  }


  void _openDetail(int index) {
    HapticFeedback.lightImpact();
    final item = savedPasswords[index];
    showEditPasswordSheet(
      context,
      initialSite: item["site"] ?? "",
      initialUsername: item["username"] ?? "",
      initialPassword: item["password"] ?? "",
      initialNote: item["note"] ?? "",
      onSave: ({
        required String site,
        required String username,
        required String password,
        required String note,
      }) {
        setState(() {
          savedPasswords[index] = {
            "site": site,
            "username": username,
            "password": password,
            "note": note,
          };
        });
      },

      onShare: () {
        final data =
            "Site: ${item["site"]}\nUsername: ${item["username"]}\nPassword: ${item["password"]}\nNote: ${item["note"]}";
        Share.share(data);
      },

    );
  }


  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      backgroundColor: isDark ? Color(0xFF202125)  : Color(0xFFeff3f4),
      appBar: AppBar(
        title: const Text(
          "Password Manager",
          style: TextStyle(fontFamily: 'inter'),
        ),
        centerTitle: true,
        automaticallyImplyLeading: false,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new_outlined),
          onPressed: () {
            HapticFeedback.mediumImpact();
            Navigator.pop(context);
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(
              child: savedPasswords.isEmpty
                  ? const Center(child: Text("No passwords added yet."))
                  : ListView.builder(
                itemCount: savedPasswords.length,
                itemBuilder: (context, index) {
                  final data = savedPasswords[index];
                  final site = data["site"] ?? "";
                  final isFirst = index == 0;
                  final isLast = index == savedPasswords.length - 1;

                  return Container(
                    decoration: BoxDecoration(
                      color: isDark ? const Color(0XFF262728) : Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: isFirst ? const Radius.circular(14) : Radius.zero,
                        topRight: isFirst ? const Radius.circular(14) : Radius.zero,
                        bottomLeft: isLast ? const Radius.circular(14) : Radius.zero,
                        bottomRight: isLast ? const Radius.circular(14) : Radius.zero,
                      ),
                      border: Border.all(color: Colors.transparent),
                    ),
                    child: Column(
                      children: [
                        InkWell(
                          onTap: () => _openDetail(index),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 9),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(
                                  child: Text(
                                    site,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontFamily: 'opensans',
                                    ),
                                  ),
                                ),
                                const Icon(
                                  Icons.arrow_forward_ios,
                                  size: 18,
                                  color: Colors.grey,
                                ),
                              ],
                            ),
                          ),
                        ),
                        if (!isLast)
                          Divider(
                            color: isDark ? Colors.grey[800] : Colors.grey[300],
                            height: 0,
                          ),
                      ],
                    ),
                  );
                },
              ),

            ),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _addNewPassword,
                icon: const Icon(Icons.add),
                label: const Text("Add Password"),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  backgroundColor: isDark ? Colors.white : Colors.black,
                  foregroundColor: isDark ? Colors.black : Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  textStyle: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'inter',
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

import 'package:flutter/material.dart';

void showAddPasswordSheet(
  BuildContext context,
    Function(String site, String username, String password, String note) onSave,
) {
  final siteController = TextEditingController();
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();
  final noteController = TextEditingController();
  bool isPasswordVisible = false;
  bool isSaveEnabled = false;

  void checkSaveEnabled() {
    isSaveEnabled =
        siteController.text.trim().isNotEmpty &&
        usernameController.text.trim().isNotEmpty &&
        passwordController.text.trim().isNotEmpty;
  }

  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.grey[100],
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context) {
      final isDark = Theme.of(context).brightness == Brightness.dark;
      return FractionallySizedBox(
        heightFactor: 0.95,
        child: StatefulBuilder(
          builder: (context, setState) {
            siteController.addListener(() {
              setState(() {
                checkSaveEnabled();
              });
            });
            usernameController.addListener(() {
              setState(() {
                checkSaveEnabled();
              });
            });
            passwordController.addListener(() {
              setState(() {
                checkSaveEnabled();
              });
            });

            return Padding(
              padding: EdgeInsets.only(
                left: 20,
                right: 20,
                top: 15,
                bottom: MediaQuery.of(context).viewInsets.bottom + 20,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.max,
                children: [
                  // Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text(
                          "Cancel",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            fontFamily: 'inter',
                            color: Colors.blue,
                          ),
                        ),
                      ),
                      const Text(
                        "Add password",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                          fontFamily: 'inter',
                        ),
                      ),
                      TextButton(
                        onPressed: isSaveEnabled
                            ? () {
                                final site = siteController.text.trim();
                                if (site.isEmpty) return;

                                onSave(
                                  siteController.text.trim(),
                                  usernameController.text.trim(),
                                  passwordController.text.trim(),
                                  noteController.text.trim(),
                                );
                                Navigator.pop(context);

                        }
                            : null,
                        child: Text(
                          "Save",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            fontFamily: 'inter',
                            color: isSaveEnabled ? Colors.blue : Colors.grey,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),


                  _inputRow(
                    label: "Site",
                    controller: siteController,
                    hintText: "example.com",
                    isDark: isDark,
                  ),

                  const SizedBox(height: 16),

                  Container(
                    padding: const EdgeInsets.symmetric(
                      vertical: 12,
                      horizontal: 16,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      children: [
                        SizedBox(
                          height: 45,
                          child: Row(
                            children: [
                              const Text("Username", style: _labelStyle),
                              const SizedBox(width: 8),
                              Expanded(
                                child: TextField(
                                  controller: usernameController,
                                  textAlign: TextAlign.right,
                                  decoration: const InputDecoration.collapsed(
                                    hintText: "optional",
                                    hintStyle: _hintStyle,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        _divider(isDark),
                        SizedBox(
                          height: 45,
                          child: Row(
                            children: [
                              const Text("Password", style: _labelStyle),
                              const SizedBox(width: 8),
                              Expanded(
                                child: TextField(
                                  controller: passwordController,
                                  obscureText: !isPasswordVisible,
                                  textAlign: TextAlign.right,
                                  decoration: const InputDecoration.collapsed(
                                    hintText: "password",
                                    hintStyle: _hintStyle,
                                  ),
                                ),
                              ),
                              IconButton(
                                icon: Icon(
                                  isPasswordVisible
                                      ? Icons.visibility_off
                                      : Icons.visibility,
                                  size: 20,
                                  color: Colors.blue,
                                ),
                                onPressed: () {
                                  setState(() {
                                    isPasswordVisible = !isPasswordVisible;
                                  });
                                },
                              ),
                            ],
                          ),
                        ),
                        _divider(isDark),

                        const SizedBox(height: 10),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Padding(
                              padding: EdgeInsets.only(top: 12),
                              child: Text("Note", style: _labelStyle),
                            ),
                          ],
                        ),
                        TextField(
                          controller: noteController,
                          maxLines: 3,
                          decoration: const InputDecoration.collapsed(
                            hintText: "",
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      );
    },
  );
}

Widget _inputRow({
  required String label,
  required TextEditingController controller,
  required String hintText,
  required bool isDark,
}) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
    ),
    child: Row(
      children: [
        Text(label, style: _labelStyle),
        const Spacer(),
        Expanded(
          flex: 2,
          child: TextField(
            controller: controller,
            textAlign: TextAlign.right,
            decoration: InputDecoration.collapsed(
              hintText: hintText,
              hintStyle: _hintStyle,
            ),
            maxLines: 1,
          ),
        ),
      ],
    ),
  );
}

Widget _divider(bool isDark) {
  return Divider(
    height: 0.5,
    thickness: 0.85,
    color: isDark ? Colors.grey.shade700 : Colors.grey.shade300,
  );
}

const _labelStyle = TextStyle(
  fontWeight: FontWeight.w600,
  fontFamily: 'inter',
  fontSize: 16,
);

const _hintStyle = TextStyle(
  color: Colors.grey,
  fontWeight: FontWeight.w600,
  fontFamily: 'inter',
  fontSize: 16,
);

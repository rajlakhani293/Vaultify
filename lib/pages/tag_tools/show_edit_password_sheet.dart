import 'package:flutter/material.dart';

void showEditPasswordSheet(
    BuildContext context, {
      required String initialSite,
      required String initialUsername,
      required String initialPassword,
      required String initialNote,
      required Function({
      required String site,
      required String username,
      required String password,
      required String note,
      }) onSave,
      required Function() onShare,
    }) {

  final siteController = TextEditingController(text: initialSite);
  final usernameController = TextEditingController(text: initialUsername);
  final passwordController = TextEditingController(text: initialPassword);
  final noteController = TextEditingController(text: initialNote);

  bool isPasswordVisible = false;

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

            siteController.addListener(() => setState(() {}));
            usernameController.addListener(() => setState(() {}));
            passwordController.addListener(() => setState(() {}));
            noteController.addListener(() => setState(() {}));

            bool isChanged() {
              return siteController.text.trim() != initialSite.trim() ||
                  usernameController.text.trim() != initialUsername.trim() ||
                  passwordController.text.trim() != initialPassword.trim() ||
                  noteController.text.trim() != initialNote.trim();
            }

            final bool canSave = isChanged() &&
                siteController.text.trim().isNotEmpty &&
                usernameController.text.trim().isNotEmpty &&
                passwordController.text.trim().isNotEmpty;

            return Padding(
              padding: EdgeInsets.only(
                left: 10,
                right: 10,
                top: 15,
                bottom: MediaQuery.of(context).viewInsets.bottom + 20,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.max,
                children: [
                  // Top bar
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextButton.icon(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.arrow_back_ios_new,
                            size: 16, color: Colors.blue),
                        label: const Text(
                          "Back",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            fontFamily: 'inter',
                            color: Colors.blue,
                          ),
                        ),
                      ),
                      const Text(
                        "Edit Password",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                          fontFamily: 'inter',
                        ),
                      ),
                      Row(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.share, color: Colors.blue),
                            onPressed: onShare,
                          ),
                          TextButton(
                            onPressed: canSave
                                ? () {
                              onSave(
                                site: siteController.text.trim(),
                                username: usernameController.text.trim(),
                                password: passwordController.text.trim(),
                                note: noteController.text.trim(),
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
                                color: canSave ? Colors.blue : Colors.grey,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Site
                  _inputRow(
                    label: "Site",
                    controller: siteController,
                    hintText: "example.com",
                    isDark: isDark,
                  ),
                  const SizedBox(height: 16),

                  // Main box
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
                        // Username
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
                                  onChanged: (_) => setState(() {}),
                                ),
                              ),
                            ],
                          ),
                        ),
                        _divider(isDark),

                        // Password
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
                                  onChanged: (_) => setState(() {}),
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

                        // Note
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Padding(
                              padding: EdgeInsets.only(top: 12),
                              child: Text("Note", style: _labelStyle),
                            ),
                          ],
                        ),
                        TextField(
                          controller: noteController,
                          maxLines: 3,
                          onChanged: (_) => setState(() {}),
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


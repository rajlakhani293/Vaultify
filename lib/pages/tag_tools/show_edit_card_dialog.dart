import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:vaultify/utils/haptic_helper.dart';

class CardNumberInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final digitsOnly = newValue.text.replaceAll(RegExp(r'\D'), '');
    final truncated = digitsOnly.length > 16
        ? digitsOnly.substring(0, 16)
        : digitsOnly;

    final spaced = StringBuffer();
    for (int i = 0; i < truncated.length; i++) {
      if (i % 4 == 0 && i != 0) spaced.write(' ');
      spaced.write(truncated[i]);
    }

    return TextEditingValue(
      text: spaced.toString(),
      selection: TextSelection.collapsed(offset: spaced.length),
    );
  }
}

class ExpiryDateInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    var digits = newValue.text.replaceAll(RegExp(r'\D'), '');
    if (digits.length > 4) digits = digits.substring(0, 4);

    String formatted = '';
    for (int i = 0; i < digits.length; i++) {
      if (i == 2) formatted += '/';
      formatted += digits[i];
    }

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}

class CvvInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final digitsOnly = newValue.text.replaceAll(RegExp(r'\D'), '');
    final truncated = digitsOnly.length > 3
        ? digitsOnly.substring(0, 3)
        : digitsOnly;

    return TextEditingValue(
      text: truncated,
      selection: TextSelection.collapsed(offset: truncated.length),
    );
  }
}

void showEditCardDialog({
  required BuildContext context,
  required Map<String, String> oldCard,
  required int index,
  required void Function(int, Map<String, String>) onCardUpdated,
}) {
  final _formKey = GlobalKey<FormState>();
  final cardNumberController = TextEditingController(text: oldCard['number']);
  final nameController = TextEditingController(text: oldCard['name']);
  final expiryController = TextEditingController(text: oldCard['expiry']);
  final cvvController = TextEditingController(text: oldCard['cvv']);
  final bankNameController = TextEditingController(text: oldCard['bank']);

  bool hasChanged = false;

  void checkChanges() {
    final current = {
      'number': cardNumberController.text,
      'name': nameController.text,
      'expiry': expiryController.text,
      'cvv': cvvController.text,
      'bank': bankNameController.text,
    };

    bool changed = false;
    current.forEach((key, value) {
      if (value.trim() != (oldCard[key]?.trim() ?? '')) {
        changed = true;
      }
    });

    hasChanged = changed;
  }

  final isDark = Theme.of(context).brightness == Brightness.dark;
  final bgColor = isDark ? const Color(0xFF222222) : Colors.white;

  showDialog(
    context: context,
    builder: (context) {
      return StatefulBuilder(
        builder: (context, setState) {
          return AlertDialog(
            backgroundColor: bgColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            title: Text(
              "Edit Card",
              style: TextStyle(
                color: isDark ? Colors.white : Colors.black,
                fontSize: 22,
                fontWeight: FontWeight.bold,
                fontFamily: 'inter',
              ),
            ),
            content: SingleChildScrollView(
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _cardInputField(
                      controller: cardNumberController,
                      label: "Card Number",
                      icon: Icons.credit_card,
                      keyboardType: TextInputType.number,
                      isDark: isDark,
                      inputFormatters: [CardNumberInputFormatter()],
                      validator: (value) {
                        final digitsOnly = value?.replaceAll(' ', '');
                        return digitsOnly == null || digitsOnly.length != 16
                            ? "Invalid number"
                            : null;
                      },
                      onChanged: (_) => setState(() {
                        checkChanges();
                      }),
                    ),
                    _cardInputField(
                      controller: nameController,
                      label: "Name on Card",
                      icon: Icons.person,
                      isDark: isDark,
                      validator: (value) =>
                          value == null || value.isEmpty ? "Enter name" : null,
                      onChanged: (_) => setState(() {
                        checkChanges();
                      }),
                    ),
                    _cardInputField(
                      controller: expiryController,
                      label: "Expiry Date (MM/YY)",
                      icon: Icons.date_range,
                      keyboardType: TextInputType.number,
                      isDark: isDark,
                      inputFormatters: [ExpiryDateInputFormatter()],
                      validator: (value) =>
                          value == null ||
                              !RegExp(r'^\d{2}/\d{2}$').hasMatch(value)
                          ? "Invalid expiry"
                          : null,
                      onChanged: (_) => setState(() {
                        checkChanges();
                      }),
                    ),
                    _cardInputField(
                      controller: cvvController,
                      label: "CVV",
                      icon: Icons.lock,
                      keyboardType: TextInputType.number,
                      isDark: isDark,
                      inputFormatters: [CvvInputFormatter()],
                      validator: (value) => value == null || value.length != 3
                          ? "Invalid CVV"
                          : null,
                      onChanged: (_) => setState(() {
                        checkChanges();
                      }),
                    ),
                    _cardInputField(
                      controller: bankNameController,
                      label: "Bank Name",
                      icon: Icons.account_balance,
                      isDark: isDark,
                      validator: (value) => value == null || value.isEmpty
                          ? "Enter bank name"
                          : null,
                      onChanged: (_) => setState(() {
                        checkChanges();
                      }),
                    ),
                  ],
                ),
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text(
                  "Cancel",
                  style: TextStyle(
                    color: Colors.grey,
                    fontFamily: 'inter',
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              ElevatedButton(
                onPressed: hasChanged && _formKey.currentState!.validate()
                    ? () async {
                        await HapticHelper.light();
                        onCardUpdated(index, {
                          'number': cardNumberController.text,
                          'name': nameController.text,
                          'expiry': expiryController.text,
                          'cvv': cvvController.text,
                          'bank': bankNameController.text,
                          'type': oldCard['type'] ?? 'Credit',
                        });
                        Navigator.pop(context);
                      }
                    : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  "Save",
                  style: TextStyle(
                    fontFamily: 'inter',
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          );
        },
      );
    },
  );
}

Widget _cardInputField({
  required TextEditingController controller,
  required String label,
  required IconData icon,
  required bool isDark,
  TextInputType keyboardType = TextInputType.text,
  String? Function(String?)? validator,
  List<TextInputFormatter>? inputFormatters,
  void Function(String)? onChanged,
}) {
  return Container(
    width: 300,
    margin: const EdgeInsets.symmetric(vertical: 6),
    child: TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      onChanged: onChanged,
      style: TextStyle(
        color: isDark ? Colors.white : Colors.black,
        fontSize: 16,
        fontFamily: 'sen',
      ),
      inputFormatters: inputFormatters,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: isDark ? Colors.white70 : Colors.black54),
        filled: true,
        fillColor: isDark ? const Color(0xFF2c2c2e) : Colors.grey[100],
        labelStyle: TextStyle(
          color: isDark ? Colors.white70 : Colors.black87,
          fontSize: 16,
          fontFamily: 'sen',
        ),
      ),
      validator: validator,
    ),
  );
}

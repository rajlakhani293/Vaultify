import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:vaultify/utils/haptic_helper.dart';

void showAddCardDialog(
  BuildContext context, {
  required String cardType,
  required Function(Map<String, String>) onCardSaved,
}) {
  final _formKey = GlobalKey<FormState>();
  final cardNumberController = TextEditingController();
  final nameController = TextEditingController();
  final expiryController = TextEditingController();
  final cvvController = TextEditingController();
  final bankNameController = TextEditingController();

  final isDark = Theme.of(context).brightness == Brightness.dark;
  final bgColor = isDark ? const Color(0xFF222222) : Colors.white;
  final inputBg = isDark ? const Color(0xFF2c2c2e) : Colors.grey[100];
  final textColor = isDark ? Colors.white : Colors.black87;

  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        backgroundColor: bgColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          "Add $cardType Card",
          style: TextStyle(
            color: textColor,
            fontSize: 22,
            fontWeight: FontWeight.bold,
            fontFamily: 'inter',
          ),
        ),
        content: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Container(
              width: double.infinity,
              child: Column(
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
                  ),
                  _cardInputField(
                    controller: nameController,
                    label: "Name on Card",
                    icon: Icons.person,
                    isDark: isDark,
                    validator: (value) =>
                        value == null || value.isEmpty ? "Enter name" : null,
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
                  ),
                  _cardInputField(
                    controller: bankNameController,
                    label: "Bank Name",
                    icon: Icons.account_balance,
                    isDark: isDark,
                    validator: (value) => value == null || value.isEmpty
                        ? "Enter bank name"
                        : null,
                  ),
                ],
              ),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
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
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            onPressed: () async{
              await HapticHelper.light();
              if (_formKey.currentState!.validate()) {
                final cardData = {
                  'number': cardNumberController.text,
                  'name': nameController.text,
                  'expiry': expiryController.text,
                  'cvv': cvvController.text,
                  'bank': bankNameController.text,
                  'type': cardType,
                };

                onCardSaved(cardData);
                Navigator.pop(context);
              }
            },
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
}

// -------------------------------------------------------------------------------------------------------------------------------------

Widget _cardInputField({
  required TextEditingController controller,
  required String label,
  required IconData icon,
  required bool isDark,
  TextInputType keyboardType = TextInputType.text,
  String? Function(String?)? validator,
  List<TextInputFormatter>? inputFormatters,
}) {
  return Container(
    width: 300,
    margin: const EdgeInsets.symmetric(vertical: 6),
    child: TextFormField(
      controller: controller,
      keyboardType: keyboardType,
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

// -------------------------------------------------------------------------------------------------------------------------------------

class CardNumberInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final digitsOnly = newValue.text.replaceAll(RegExp(r'\D'), '');
    final maxLength = 16;
    final truncated = digitsOnly.length > maxLength
        ? digitsOnly.substring(0, maxLength)
        : digitsOnly;

    final spacedText = StringBuffer();
    for (int i = 0; i < truncated.length; i++) {
      if (i % 4 == 0 && i != 0) spacedText.write(' ');
      spacedText.write(truncated[i]);
    }

    return TextEditingValue(
      text: spacedText.toString(),
      selection: TextSelection.collapsed(offset: spacedText.length),
    );
  }
}

// -------------------------------------------------------------------------------------------------------------------------------------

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

// -------------------------------------------------------------------------------------------------------------------------------------

class CvvInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final digitsOnly = newValue.text.replaceAll(RegExp(r'\D'), '');
    final maxLength = 3;
    final truncated = digitsOnly.length > maxLength
        ? digitsOnly.substring(0, maxLength)
        : digitsOnly;

    return TextEditingValue(
      text: truncated,
      selection: TextSelection.collapsed(offset: truncated.length),
    );
  }
}

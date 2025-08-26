
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vaultify/domain/app_colors.dart';
import 'package:vaultify/domain/app_routes.dart';
import 'package:vaultify/utils/haptic_helper.dart';
import 'package:vaultify/utils/network_checker.dart';
import 'package:vaultify/widgets/mobile_input.dart';

class PhoneNumberChecker extends StatefulWidget {
  const PhoneNumberChecker({super.key});

  @override
  State<PhoneNumberChecker> createState() => _PhoneNumberCheckerState();
}

class _PhoneNumberCheckerState extends State<PhoneNumberChecker> {
  final TextEditingController _phoneController = TextEditingController();
  bool showSuggestion = false;
  String? _suggestedFullNumber;

  void phoneNumberChecker () async{
    final rawNumber = _phoneController.text.replaceAll(RegExp(r'\D'), '');

    if (rawNumber.length != 10) {
      await HapticHelper.heavy();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please enter a valid 10-digit phone number"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }
    // if (!await checkInternetConnection(context)) return;
    _storeNumber(_phoneController.text);
    await Navigator.pushNamed(context, AppRoutes.verify_otp);
    _phoneController.clear();

  }

  @override
  void initState() {
    super.initState();
    _loadStoredNumber();
    // printAllSharedPrefs();
  }

  // Future<void> printAllSharedPrefs() async {
  //   final prefs = await SharedPreferences.getInstance();
  //   final keys = prefs.getKeys();
  //
  //   if (keys.isEmpty) {
  //     print("🔍 SharedPreferences is empty.");
  //   } else {
  //     print("📦 SharedPreferences content:");
  //     for (String key in keys) {
  //       print("➡️ $key: ${prefs.get(key)}");
  //     }
  //   }
  // }

  // Future<void> clearAllSharedPrefs() async {
  //   final prefs = await SharedPreferences.getInstance();
  //   await prefs.clear();
  //   print("🧹 SharedPreferences cleared.");
  // }

  Future<void> _loadStoredNumber() async {
    final prefs = await SharedPreferences.getInstance();
    final stored = prefs.getString('saved_phone');
    if (stored != null && stored.isNotEmpty) {
      setState(() {
        _suggestedFullNumber = "+91 $stored";
        showSuggestion = true;
      });
    }
  }

  Future<void> _storeNumber(String formatted) async {
    final prefs = await SharedPreferences.getInstance();

    final alreadyStored = prefs.getString('saved_phone');
    if (alreadyStored != null && alreadyStored.isNotEmpty) return;

    final digits = formatted.replaceAll(RegExp(r'\D'), '');
    if (digits.length >= 10) {
      final phone = digits.substring(digits.length - 10);
      await prefs.setString('saved_phone', phone);
      print("Stored number: $phone");
    }
  }

  String _formatWithSpace(String number) {
    final digits = number.replaceAll(RegExp(r'\D'), '');
    if (digits.length <= 5) return digits;
    return '${digits.substring(0, 5)} ${digits.substring(5)}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),
              ClipRRect(
                borderRadius: BorderRadius.circular(7),
                child: Image.asset(
                  'assets/logo/vaultify-high-resolution-logo.png',
                  scale: 25,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Welcome to Vaultify',
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.w600,
                  fontFamily: 'inter',
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Enter your phone number',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  fontFamily: 'inter',
                  color: Colors.black.withOpacity(0.7),
                ),
              ),
              const SizedBox(height: 26),
              MobileInput(controller: _phoneController),
              const SizedBox(height: 16),

              if (showSuggestion && _suggestedFullNumber != null)
                GestureDetector(
                  onTap: () async {
                    await HapticHelper.medium();
                    final onlyDigits = _suggestedFullNumber!.replaceAll(
                      RegExp(r'[^\d]'),
                      '',
                    );
                    final withoutCode = onlyDigits.length > 10
                        ? onlyDigits.substring(onlyDigits.length - 10)
                        : onlyDigits;
                    final formatted = _formatWithSpace(withoutCode);

                    setState(() {
                      _phoneController.value = TextEditingValue(
                        text: formatted,
                        selection: TextSelection.collapsed(
                          offset: formatted.length,
                        ),
                      );
                      showSuggestion = false;
                    });
                  },
                  child: Container(
                    width: 155,
                    height: 35,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Colors.grey.shade400,
                        width: 2,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.phone_android,
                          size: 18,
                          color: Colors.black,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          _suggestedFullNumber!,
                          style: const TextStyle(
                            fontFamily: 'inter',
                            fontSize: 14,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

              const Spacer(),

              ElevatedButton(
                onPressed: () {
                  phoneNumberChecker();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.buttonlightmode,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: const Center(
                  child: Text(
                    "Continue",
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                      fontFamily: 'inter',
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

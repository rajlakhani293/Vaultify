import 'package:flutter/material.dart';
import 'package:vaultify/domain/app_colors.dart';
import 'package:vaultify/domain/app_routes.dart';
import 'package:vaultify/utils/network_checker.dart';
import 'package:vaultify/widgets/custom_text_field.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();

  void signup() async{

    // if (!await checkInternetConnection(context)) return;

    if (_formKey.currentState!.validate()) {
      Navigator.pushReplacementNamed(context, AppRoutes.upper_navigation_bar);
    }
  }

  String? _validateNotEmpty(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName is required';
    }
    return null;
  }

  String? _validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Email is required';
    }

    final emailRegex = RegExp(
      r"^[a-zA-Z0-9](?!.*?[._]{2})[a-zA-Z0-9._%+-]{1,63}@[a-zA-Z0-9-]{2,63}\.(in|co\.in|gov\.in|nic\.in|org\.in|ac\.in|com)$",
    );
    if (!emailRegex.hasMatch(value.trim())) {
      return 'Enter a valid email';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: Padding(
            padding: const EdgeInsets.only(
              left: 16,
              top: 15,
              right: 16,
              bottom: 20,
            ),
            child: Column(
              children: [
                Row(
                  children: const [
                    Text(
                      "what's your name?",
                      style: TextStyle(
                        fontSize: 25,
                        fontFamily: 'inter',
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Text(
                      'Let us know how to properly address you',
                      style: TextStyle(
                        fontSize: 15,
                        fontFamily: 'inter',
                        fontWeight: FontWeight.w600,
                        color: Colors.black.withOpacity(0.7),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 40),

                // First Name
                Container(
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: CustomTextField(
                    label: 'First Name',
                    prefixIcon: Icons.person_outline,
                    controller: _firstNameController,
                    validator: (val) => _validateNotEmpty(val, 'First Name'),
                  ),
                ),

                const SizedBox(height: 32),

                // Last Name
                Container(
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: CustomTextField(
                    label: 'Last Name',
                    prefixIcon: Icons.person_outline,
                    controller: _lastNameController,
                    validator: (val) => _validateNotEmpty(val, 'Last Name'),
                  ),
                ),

                const SizedBox(height: 32),

                // Email
                Container(
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: CustomTextField(
                    label: 'Recovery Email',
                    prefixIcon: Icons.email_outlined,
                    keyboardType: TextInputType.emailAddress,
                    controller: _emailController,
                    validator: _validateEmail,
                  ),
                ),

                const Spacer(),

                // Continue Button
                ElevatedButton(
                  onPressed: signup,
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
      ),
    );
  }
}

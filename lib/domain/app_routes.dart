import 'package:flutter/material.dart';
import 'package:vaultify/pages/auth/phone_number_checker.dart';
import 'package:vaultify/pages/auth/signup.dart';
import 'package:vaultify/pages/auth/verify_otp.dart';
import 'package:vaultify/pages/history_detail/chat_detail_screen.dart';
import 'package:vaultify/pages/splash_screen.dart';
import 'package:vaultify/pages/tag_tools/card_option.dart';
import 'package:vaultify/pages/tag_tools/credit_card.dart';
import 'package:vaultify/pages/tag_tools/debit_card.dart';
import 'package:vaultify/pages/tag_tools/password_manager_page.dart';
import 'package:vaultify/pages/upper_navigation_bar/library_screen.dart';
import 'package:vaultify/pages/upper_navigation_bar/upper_navigation_bar.dart';

class AppRoutes{
  static const String splash_screen = '/';
  static const String phone_number_checker = '/phone_number_checker';
  static const String verify_otp = '/verify_otp';
  static const String signup = '/signup';
  static const String upper_navigation_bar = '/upper_navigation_bar';
  static const String side_bar = '/side_bar';
  static const String library_screen = '/library_screen';
  static const String chat_detail_screen = '/chat_detail_screen';
  static const String card_option_screen = '/card_option_screen';
  static const String credit_card_screen = '/credit_card_screen';
  static const String debit_card_screen = '/debit_card_screen';
  static const String password_manager_screen = '/password_manager_screen';



  static Map<String, Widget Function(BuildContext)> getRoutes()=>{
    splash_screen : (context) => SplashScreen(),
    phone_number_checker : (context) => PhoneNumberChecker(),
    verify_otp : (context) => VerifyOtp(),
    signup : (context) => Signup(),
    upper_navigation_bar : (context) => UpperNavigationBar(),
    library_screen : (context) => LibraryScreen(),
    chat_detail_screen : (context) => ChatDetailScreen(),
    card_option_screen : (context) => CardOption(),
    credit_card_screen : (context) => CreditCard(),
    debit_card_screen : (context) => DebitCard(),
    password_manager_screen : (context) => PasswordManagerPage(),


  };
}
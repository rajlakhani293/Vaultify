import 'dart:async';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:pinput/pinput.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:vaultify/pages/auth/signup.dart';
import 'package:vaultify/utils/haptic_helper.dart';
import 'package:vaultify/utils/network_checker.dart';

class VerifyOtp extends StatefulWidget {
  const VerifyOtp({super.key});

  @override
  State<VerifyOtp> createState() => _VerifyOtpState();
}

class _VerifyOtpState extends State<VerifyOtp> {
  final TextEditingController otpController = TextEditingController();
  Timer? _timer;

  int _secondsLeft = 30;
  bool _canResend = false;
  bool _isVerifying = false;

  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  @override
  void initState() {
    super.initState();
    _startResendTimer();
    _initLocalNotification();
    _requestNotificationPermission();
  }

  Future<void> _initLocalNotification() async {
    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const InitializationSettings initializationSettings =
        InitializationSettings(android: initializationSettingsAndroid);

    await flutterLocalNotificationsPlugin.initialize(initializationSettings);
  }

  Future<void> _requestNotificationPermission() async {
    final status = await Permission.notification.status;
    if (status.isDenied || status.isPermanentlyDenied) {
      await Permission.notification.request();
    }
  }

  void _startResendTimer() {
    setState(() {
      _canResend = false;
      _secondsLeft = 30;
    });

    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsLeft == 0) {
        setState(() {
          _canResend = true;
        });
        timer.cancel();
      } else {
        setState(() {
          _secondsLeft--;
        });
      }
    });
  }

  String _formatTimer(int seconds) {
    final minutes = (seconds ~/ 60).toString().padLeft(2, '0');
    final secs = (seconds % 60).toString().padLeft(2, '0');
    return "$minutes:$secs";
  }

  Future<void> _validateOtp(String otp) async {
    // if (!await checkInternetConnection(context)) return;
    setState(() {
      _isVerifying = true;
    });

    await Future.delayed(const Duration(seconds: 1));

    if (otp != "1234") {
      setState(() {
        _isVerifying = false;
      });

      _showInvalidOtpNotification();
      otpController.clear();
      await HapticHelper.heavy();

      final snackBar = SnackBar(
        content: Row(
          children: const [
            Icon(Icons.error_outline, color: Colors.white),
            SizedBox(width: 8),
            Expanded(
              child: Text(
                "The OTP entered is invalid/incorrect. Please try again.",
                style: TextStyle(fontSize: 15),
              ),
            ),
          ],
        ),
        backgroundColor: Colors.red[700],
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.only(top: 20, left: 10, right: 10),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        elevation: 6,
        duration: const Duration(seconds: 3),
      );

      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(snackBar);
    } else {
      otpController.clear();
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => Signup()),
      );
    }
  }

  Future<void> _showInvalidOtpNotification() async {
    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
          'otp_error_channel',
          'OTP Errors',
          channelDescription: 'Notifies when user enters invalid OTP',
          importance: Importance.max,
          priority: Priority.high,
          icon: 'ic_stat_notification',
          // largeIcon: DrawableResourceAndroidBitmap('ic_stat_notification'),
        );

    const NotificationDetails notificationDetails = NotificationDetails(
      android: androidDetails,
    );

    await flutterLocalNotificationsPlugin.show(
      0,
      'Invalid OTP',
      'The OTP you entered is incorrect. Please try again.',
      notificationDetails,
    );
  }

  void _showResendOptions() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(20),
        child: Wrap(
          children: [
            const Center(
              child: Text(
                'Didn’t receive the OTP?',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
            ),
            const SizedBox(height: 16),
            ListTile(
              leading: const Icon(Icons.sms),
              title: const Text('Resend via SMS'),
              onTap: () {
                Navigator.pop(context);
                _handleResend("SMS");
              },
            ),
            ListTile(
              leading: const FaIcon(
                FontAwesomeIcons.whatsapp,
                color: Colors.green,
              ),
              title: const Text('Resend via WhatsApp'),
              onTap: () {
                Navigator.pop(context);
                _handleResend("WhatsApp");
              },
            ),
          ],
        ),
      ),
    );
  }

  void _handleResend(String method) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('OTP sent via $method')));
    _startResendTimer();
  }

  @override
  void dispose() {
    otpController.dispose();
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final defaultPinTheme = PinTheme(
      width: 60,
      height: 60,
      textStyle: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black, width: 2),
        borderRadius: BorderRadius.circular(16),
      ),
    );

    final focusedPinTheme = defaultPinTheme.copyDecorationWith(
      border: Border.all(
        color: const Color.fromRGBO(114, 178, 238, 1),
        width: 2,
      ),
      borderRadius: BorderRadius.circular(8),
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'OTP Verify',
          style: TextStyle(fontSize: 22, fontFamily: 'sen'),
        ),
        centerTitle: true,
        automaticallyImplyLeading: false,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new_outlined,),
          onPressed: () async{
            await HapticHelper.medium();
            Navigator.pop(context);
          },
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),
              const Text(
                'Verify your phone number',
                style: TextStyle(fontSize: 25, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 7),
               Text(
                'Enter the OTP sent to your number',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black.withOpacity(0.7),
                ),
              ),
              const SizedBox(height: 35),
              Center(
                child: Pinput(
                  length: 4,
                  autofocus: true,
                  controller: otpController,
                  onCompleted: _validateOtp,
                  defaultPinTheme: defaultPinTheme,
                  focusedPinTheme: focusedPinTheme,
                ),
              ),
              const SizedBox(height: 30),
              Center(
                child: Column(
                  children: [
                    if (_isVerifying)
                      const Text(
                        'Verifying...',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                          fontFamily: 'sen',
                        ),
                      )
                    else if (_canResend)
                      GestureDetector(
                        onTap: () => _handleResend("SMS"),
                        child: RichText(
                          text: const TextSpan(
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Colors.black,
                              fontFamily: 'sen',
                            ),
                            children: [
                              TextSpan(text: "Didn’t get the OTP? "),
                              TextSpan(
                                text: "Resend OTP",
                                style: TextStyle(
                                  color: Colors.blue,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                    else
                      Text(
                        'Having trouble? Request a new OTP in ${_formatTimer(_secondsLeft)}',
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          color: Colors.grey,
                        ),
                      ),
                    const SizedBox(height: 15),
                    if (_canResend && !_isVerifying)
                      GestureDetector(
                        onTap: _showResendOptions,
                        child: const Text(
                          'Try more options',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.black,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

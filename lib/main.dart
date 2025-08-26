import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get_storage/get_storage.dart';
import 'package:provider/provider.dart';
import 'package:vaultify/provider/note_provider.dart';
import 'domain/app_routes.dart';
import 'domain/app_themes.dart';
import 'domain/cubits/themecubit.dart';
import 'domain/cubits/themestates.dart';

final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
FlutterLocalNotificationsPlugin();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();

  const AndroidInitializationSettings initializationSettingsAndroid =
  AndroidInitializationSettings('@mipmap/ic_launcher');

  const InitializationSettings initializationSettings =
  InitializationSettings(android: initializationSettingsAndroid);

  await flutterLocalNotificationsPlugin.initialize(initializationSettings);
  runApp(
    MultiBlocProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => NoteProvider()),
        BlocProvider<ThemeCubit>(create: (_) => ThemeCubit()),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeStates>(
      builder: (context, state) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Vaultify',
          theme: state is LightThemeStates ? AppThemes.lightTheme : AppThemes.darkTheme,
          routes: AppRoutes.getRoutes(),
          initialRoute: AppRoutes.splash_screen,
        );
      },
    );
  }
}


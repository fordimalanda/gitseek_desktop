import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:window_manager/window_manager.dart';
import 'package:google_fonts/google_fonts.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  await windowManager.ensureInitialized();
  WindowOptions windowOptions = const WindowOptions(
    size: Size(1200, 800),
    minimumSize: Size(800, 600),
    center: true,
    backgroundColor: Colors.transparent,
    skipTaskbar: false,
    title: 'GitSeek',
    titleBarStyle: TitleBarStyle.hidden,
  );
  windowManager.waitUntilReadyToShow(windowOptions, () async {
    await windowManager.show();
    await windowManager.focus();
  });

  runApp(const GitSeekApp());
}

class GitSeekApp extends StatelessWidget {
  const GitSeekApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Thème sombre et moderne (inspiré de GitHub/Vercel)
    final darkTheme = ShadThemeData(
      brightness: Brightness.dark,
      colorScheme: const ShadSlateColorScheme.dark(
        background: Color(0xFF0F1115),
        primary: Color(0xFF3B82F6),
      ),
      textTheme: ShadTextTheme(
        family: GoogleFonts.inter().fontFamily,
      ),
      radius: BorderRadius.circular(12),
    );

    return ShadApp(
      title: 'GitSeek',
      themeMode: ThemeMode.dark,
      darkTheme: darkTheme,
      home: const Scaffold(
        backgroundColor: Color(0xFF0F1115),
        body: Center(
          child: ShadCard(
            child: Text(
              'Bienvenue dans GitSeek Desktop\n(Initialisation...)',
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
    );
  }
}
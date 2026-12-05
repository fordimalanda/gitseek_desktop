import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:window_manager/window_manager.dart';
import 'injection_container.dart' as di;
import 'features/settings/presentation/bloc/settings_bloc.dart';
import 'features/settings/presentation/bloc/settings_event.dart';
import 'features/settings/presentation/pages/settings_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialisation de GetIt (Injection de dépendances)
  await di.init(); 

  // Initialisation de la fenêtre Desktop
  await windowManager.ensureInitialized();
  WindowOptions windowOptions = const WindowOptions(
    size: Size(1200, 800),
    minimumSize: Size(800, 600),
    center: true,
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
    // Configuration du thème Shadcn ultra-moderne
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

    return BlocProvider(
      create: (context) => di.sl<SettingsBloc>()..add(LoadSettingsEvent()),
      child: ShadApp(
        title: 'GitSeek',
        theme: darkTheme, // On passe le thème directement ici
        home: const SettingsPage(),
      ),
    );
  }
}
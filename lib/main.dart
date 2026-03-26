import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'screens/hero_screen.dart';
import 'screens/main_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  runApp(const NoctuaApp());
}

class NoctuaApp extends StatelessWidget {
  const NoctuaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Noctua',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF121212),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFF5C518),
          surface: Color(0xFF1E1E1E),
          onPrimary: Colors.black,
        ),
        sliderTheme: const SliderThemeData(
          activeTrackColor: Color(0xFFF5C518),
          inactiveTrackColor: Color(0xFF3A3A3A),
          thumbColor: Color(0xFFF5C518),
          trackHeight: 3.0,
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const HeroScreen(),
        '/main': (context) => const MainScreen(),
      },
    );
  }
}

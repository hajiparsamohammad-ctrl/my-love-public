import 'dart:math' as math;
import 'package:droplets_ui/droplets_ui.dart';
import 'package:flutter/material.dart';

part 'screens/welcome_screen.dart';
part 'screens/access_gate.dart';
part 'screens/birthday_reveal.dart';
part 'screens/surprise_home.dart';
part 'screens/secret_vault.dart';
part 'widgets/shared_widgets.dart';

const _background = Color(0xFF080A12);
const _panel = Color(0xFF101421);
const _pink = Color(0xFFFF6B9D);
const _lavender = Color(0xFFA78BFA);
const _text = Color(0xFFE8EAF2);
const _muted = Color(0xFFA7A9C4);

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const BirthdayApp());
}

class BirthdayApp extends StatelessWidget {
  const BirthdayApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'My Love — Birthday Experience',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: _background,
      colorScheme: const ColorScheme.dark(primary: _pink, secondary: _lavender, surface: _panel),
      fontFamily: 'Georgia',
      useMaterial3: true,
    ),
    builder: (context, child) => LiquidTheme(
      data: const LiquidThemeData(material: LiquidMaterial(tint: Color(0x1FFFFFFF), blurSigma: 7)),
      child: child ?? const SizedBox.shrink(),
    ),
    home: const WelcomeScreen(),
  );
}

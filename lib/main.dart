import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const MiApp());
}

class AppColores {
  AppColores._();

  // ── Paleta base ──
  static const Color blancoFondo = Color(0xFFF8F9FB);
  static const Color azulClaro = Color(0xFFE1ECF7);
  static const Color azulMedio = Color(0xFFAECBEB);
  static const Color azulPrimario = Color(0xFF83B0E1);

  // ── Derivados ──
  static const Color azulOscuro = Color(0xFF3A6DA5);
  static const Color azulProfundo = Color(0xFF1A3A5C);
  static const Color azulSuave = Color(0xFFC5D9F0);
  static const Color azulHielo = Color(0xFFEDF3FA);

  // ── Complementarios ──
  static const Color verdeExito = Color(0xFF4CAF82);
  static const Color verdeClaro = Color(0xFFE8F5EE);
  static const Color rojoDescuento = Color(0xFFE05555);
  static const Color rojoClaro = Color(0xFFFDEAEA);
  static const Color naranjaAcento = Color(0xFFF0A04B);
  static const Color naranjaClaro = Color(0xFFFEF3E5);
  static const Color moradoAcento = Color(0xFF8B7EC8);
  static const Color moradoClaro = Color(0xFFF0EDFA);

  // ── Neutros ──
  static const Color textoPrimario = Color(0xFF1C2B3A);
  static const Color textoSecundario = Color(0xFF6B7B8D);
  static const Color textoDeshabilitado = Color(0xFFA0AEC0);
  static const Color bordeClaro = Color(0xFFDDE4EE);
  static const Color blanco = Color(0xFFFFFFFF);
  static const Color sombra = Color(0x1A3A5C66);
}

class MiApp extends StatelessWidget {
  const MiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Catálogo de Productos',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme(
          brightness: Brightness.light,
          primary: AppColores.azulPrimario,
          onPrimary: AppColores.blanco,
          primaryContainer: AppColores.azulClaro,
          onPrimaryContainer: AppColores.azulProfundo,
          secondary: AppColores.azulMedio,
          onSecondary: AppColores.azulProfundo,
          secondaryContainer: AppColores.azulHielo,
          onSecondaryContainer: AppColores.azulOscuro,
          tertiary: AppColores.moradoAcento,
          onTertiary: AppColores.blanco,
          tertiaryContainer: AppColores.moradoClaro,
          onTertiaryContainer: Color(0xFF3D2E6B),
          error: AppColores.rojoDescuento,
          onError: AppColores.blanco,
          errorContainer: AppColores.rojoClaro,
          onErrorContainer: Color(0xFF8B1A1A),
          surface: AppColores.blancoFondo,
          onSurface: AppColores.textoPrimario,
          surfaceContainerHighest: AppColores.azulClaro,
          onSurfaceVariant: AppColores.textoSecundario,
          outline: AppColores.bordeClaro,
          shadow: AppColores.sombra,
        ),
        scaffoldBackgroundColor: AppColores.blancoFondo,
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColores.blanco,
          elevation: 0,
        ),
        cardTheme: CardThemeData(
          color: AppColores.blanco,
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColores.azulPrimario,
            foregroundColor: AppColores.blanco,
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

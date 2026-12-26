import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:urbex_app_android/screens/auth_screen.dart';
import 'package:urbex_app_android/screens/main_wrapper.dart';
import 'package:urbex_app_android/screens/onboarding_screen.dart';
import 'package:urbex_app_android/screens/s1_welcome_screen.dart';
import 'package:urbex_app_android/theme/app_colors.dart';
import 'package:urbex_app_android/theme/app_theme.dart';

const _supabaseUrl = String.fromEnvironment('SUPABASE_URL', defaultValue: '');
const _supabaseKey = String.fromEnvironment(
  'SUPABASE_ANON_KEY',
  defaultValue: '',
);

Future<void> _initializeSupabase() async {
  if (_supabaseUrl.isEmpty || _supabaseKey.isEmpty) {
    return;
  }

  await Supabase.initialize(
    url: _supabaseUrl,
    publishableKey: _supabaseKey,
  );
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );

  await _initializeSupabase();
  runApp(const UrbexApp());
}

class UrbexApp extends StatelessWidget {
  const UrbexApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Urbex App',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: const _AppGate(),
    );
  }
}

class _AppGate extends StatefulWidget {
  const _AppGate();

  @override
  State<_AppGate> createState() => _AppGateState();
}

class _AppGateState extends State<_AppGate> {
  late final Future<Widget> _initialScreen = _resolveInitialScreen();

  Future<Widget> _resolveInitialScreen() async {
    if (_supabaseUrl.isEmpty || _supabaseKey.isEmpty) {
      return const _ConfigurationErrorScreen();
    }

    final userId = Supabase.instance.client.auth.currentUser?.id;
    if (userId == null) {
      return const WelcomeScreen();
    }

    try {
      final profile = await Supabase.instance.client
          .from('user_profiles')
          .select('id')
          .eq('id', userId)
          .maybeSingle()
          .timeout(const Duration(seconds: 10));

      return profile == null ? const OnboardingScreen() : const MainWrapper();
    } catch (_) {
      return const AuthScreen();
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Widget>(
      future: _initialScreen,
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          return snapshot.data!;
        }

        return const _SplashScreen();
      },
    );
  }
}

class _SplashScreen extends StatelessWidget {
  const _SplashScreen();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: AppColors.backgroundDark,
      body: Center(
        child: CircularProgressIndicator(color: AppColors.accentBlue1),
      ),
    );
  }
}

class _ConfigurationErrorScreen extends StatelessWidget {
  const _ConfigurationErrorScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Urbex App',
                  textAlign: TextAlign.center,
                  style: Theme.of(
                    context,
                  ).textTheme.displayLarge?.copyWith(fontSize: 34),
                ),
                const SizedBox(height: 16),
                const Text(
                  'La app no está configurada correctamente. Falta la conexión con Supabase en este build.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: AppColors.textBody, height: 1.4),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Publica una nueva release con SUPABASE_URL y SUPABASE_ANON_KEY.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: AppColors.textMuted, height: 1.4),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

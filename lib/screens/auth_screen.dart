import 'dart:async';

import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../theme/app_colors.dart';
import 'onboarding_screen.dart';
import 'main_wrapper.dart';

const _googleAuthRedirectUri = 'com.urbex.app://login-callback';

class AuthScreen extends StatefulWidget {
  final bool isLogin;
  final Map<String, dynamic>? onboardingData;

  const AuthScreen({
    super.key,
    this.isLogin = true,
    this.onboardingData,
  });

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final _usernameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;
  late bool _isLogin;
  bool _showPassword = false;
  bool _googleAuthPending = false;
  late final StreamSubscription<AuthState> _authSubscription;

  @override
  void initState() {
    super.initState();
    _isLogin = widget.isLogin;
    _authSubscription = Supabase.instance.client.auth.onAuthStateChange.listen(
      _handleAuthStateChange,
    );
  }

  @override
  void dispose() {
    unawaited(_authSubscription.cancel());
    _usernameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  bool _validateInputs() {
    final email = _emailController.text.trim();
    final password = _passwordController.text;
    final username = _usernameController.text.trim();

    if (!_isLogin && username.isEmpty) {
      _showError('Por favor ingresa tu nombre de explorador');
      return false;
    }

    if (email.isEmpty || !email.contains('@')) {
      _showError('Email inválido');
      return false;
    }

    if (password.isEmpty || password.length < 8) {
      _showError('La contraseña debe tener al menos 8 caracteres');
      return false;
    }

    return true;
  }

  void _showError(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppColors.accentRed1,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _showMessage(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppColors.accentBlue1,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _handleAuthStateChange(AuthState authState) {
    if (!_googleAuthPending || authState.event != AuthChangeEvent.signedIn) {
      return;
    }

    _googleAuthPending = false;
    final userId = authState.session?.user.id;
    if (userId != null) {
      unawaited(_completeGoogleSignIn(userId));
    }
  }

  Future<void> _completeGoogleSignIn(String userId) async {
    try {
      await _navigateAfterAuthentication(
        userId,
        onboardingData: widget.onboardingData,
      );
    } on AuthException catch (e) {
      _showError(e.message);
    } catch (e) {
      _showError('Error: $e');
    }
  }

  Future<void> _navigateAfterAuthentication(
    String userId, {
    Map<String, dynamic>? onboardingData,
  }) async {
    final profile = await Supabase.instance.client
        .from('user_profiles')
        .select('id')
        .eq('id', userId)
        .maybeSingle()
        .timeout(const Duration(seconds: 10));

    if (profile == null && onboardingData != null) {
      await _saveOnboardingProfile(userId, onboardingData);
    }

    if (!mounted) return;

    final destination = profile == null && onboardingData == null
        ? const OnboardingScreen()
        : const MainWrapper();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => destination),
    );
  }

  Future<void> _saveOnboardingProfile(
    String userId,
    Map<String, dynamic> onboardingData,
  ) {
    return Supabase.instance.client
        .from('user_profiles')
        .insert({
          'id': userId,
          'explorer_type': onboardingData['explorer_type'] ?? '',
          'favorite_places': onboardingData['favorite_places'] ?? [],
          'frequency': onboardingData['frequency'] ?? '',
          'group_preference': onboardingData['group_preference'] ?? '',
          'motivation': onboardingData['motivation'] ?? '',
        })
        .timeout(const Duration(seconds: 10));
  }

  Future<void> _signInWithGoogle() async {
    if (_isLoading) return;
    setState(() {
      _isLoading = true;
      _googleAuthPending = true;
    });

    try {
      final launched = await Supabase.instance.client.auth
          .signInWithOAuth(
            OAuthProvider.google,
            redirectTo: _googleAuthRedirectUri,
          )
          .timeout(const Duration(seconds: 30));

      if (!launched) {
        _googleAuthPending = false;
        _showError('No se pudo abrir el inicio de sesión de Google.');
      }
    } on AuthException catch (e) {
      _googleAuthPending = false;
      _showError(e.message);
    } catch (e) {
      _googleAuthPending = false;
      _showError('Error: $e');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _authenticate() async {
    if (!_validateInputs()) return;

    if (_isLoading) return;
    _googleAuthPending = false;
    setState(() => _isLoading = true);

    try {
      if (_isLogin) {
        final response = await Supabase.instance.client.auth
            .signInWithPassword(
              email: _emailController.text.trim(),
              password: _passwordController.text,
            )
            .timeout(const Duration(seconds: 30));

        final userId = response.session?.user.id;
        if (userId != null) {
          await _navigateAfterAuthentication(userId);
        }
      } else {
        // Sign Up Mode
        final username = _usernameController.text.trim();
        final response = await Supabase.instance.client.auth
            .signUp(
              email: _emailController.text.trim(),
              password: _passwordController.text,
              data: {
                'username': username,
              },
            )
            .timeout(const Duration(seconds: 30));

        final userId = response.session?.user.id;

        if (response.session == null) {
          // Email confirmation is active
          _showMessage(
            '¡Cuenta creada! Revisa tu correo electrónico para confirmar.',
          );
          setState(() => _isLogin = true);
          return;
        }

        // If session exists, we are logged in, save profile if we have onboarding data
        if (userId != null && widget.onboardingData != null) {
          try {
            await _saveOnboardingProfile(userId, widget.onboardingData!);
          } catch (profileError) {
            debugPrint('Error inserting profile: $profileError');
            // We ignore it here so we don't block the user if it is just a DB permission error,
            // but we let them pass to the main app.
          }
        }

        if (!mounted) return;
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const MainWrapper()),
        );
      }
    } on AuthException catch (e) {
      _showError(e.message);
    } catch (e) {
      if (e.toString().contains('TimeoutException')) {
        _showError('Timeout en la conexión. Intenta de nuevo.');
      } else {
        _showError('Error: $e');
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 20),

              // Badge / Icon S7
              Center(
                child: Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: AppColors.accentBlue1.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppColors.accentBlue1.withValues(alpha: 0.3),
                    ),
                  ),
                  child: const Icon(
                    Icons.explore_rounded,
                    color: AppColors.accentBlue1,
                    size: 30,
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Title and Subtitle S7
              Text(
                _isLogin ? 'Bienvenido de nuevo' : 'Casi listo, explorador',
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 6),
              Text(
                _isLogin
                    ? 'Inicia sesión para continuar tu aventura'
                    : 'Crea tu cuenta para guardar tu perfil',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: Colors.white.withValues(alpha: 0.4),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 36),

              // Form fields
              if (!_isLogin) ...[
                _CustomAuthField(
                  controller: _usernameController,
                  hint: 'Nombre de explorador',
                  icon: Icons.person_rounded,
                ),
                const SizedBox(height: 16),
              ],

              _CustomAuthField(
                controller: _emailController,
                hint: 'correo@email.com',
                icon: Icons.mail_rounded,
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 16),

              _CustomAuthField(
                controller: _passwordController,
                hint: 'Contraseña segura',
                icon: Icons.lock_rounded,
                isPassword: true,
                showPassword: _showPassword,
                onToggleVisibility: () {
                  setState(() => _showPassword = !_showPassword);
                },
              ),

              // Password Hint for Register Mode
              if (!_isLogin) ...[
                const SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: Row(
                    children: [
                      Icon(
                        Icons.info_outline_rounded,
                        size: 14,
                        color: Colors.white.withValues(alpha: 0.5),
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          'Min. 8 caracteres con número y símbolo',
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.white.withValues(alpha: 0.5),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],

              const SizedBox(height: 28),

              // Primary CTA S7
              InkWell(
                onTap: _isLoading ? null : _authenticate,
                borderRadius: BorderRadius.circular(30),
                child: Container(
                  height: 58,
                  decoration: BoxDecoration(
                    gradient: AppColors.primaryGradient,
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.accentBlue1.withValues(alpha: 0.3),
                        blurRadius: 16,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Center(
                    child: _isLoading
                        ? const SizedBox(
                            width: 24,
                            height: 24,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2,
                            ),
                          )
                        : Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                _isLogin
                                    ? 'Iniciar sesión'
                                    : 'Crear cuenta gratuita',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 16,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Icon(
                                _isLogin
                                    ? Icons.login_rounded
                                    : Icons.rocket_launch_rounded,
                                size: 20,
                                color: Colors.white,
                              ),
                            ],
                          ),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // OR Divider
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 1,
                      color: Colors.white.withValues(alpha: 0.1),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      'o',
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.white.withValues(alpha: 0.25),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      height: 1,
                      color: Colors.white.withValues(alpha: 0.1),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Google Button S7
              InkWell(
                onTap: _isLoading ? null : _signInWithGoogle,
                borderRadius: BorderRadius.circular(30),
                child: Container(
                  height: 52,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.04),
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.08),
                    ),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.language_rounded, // fallback for Google icon
                        color: Colors.white,
                        size: 20,
                      ),
                      SizedBox(width: 12),
                      Text(
                        'Continuar con Google',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Terms of Service (TOS) Text S7
              if (!_isLogin) ...[
                const SizedBox(height: 28),
                Text(
                  'Al registrarte aceptas los Términos de Uso y la Política de Privacidad de Urbex.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.white.withValues(alpha: 0.3),
                    height: 1.4,
                  ),
                ),
              ],

              const SizedBox(height: 32),

              // Toggle Login/Register Link S7
              TextButton(
                onPressed: () => setState(() => _isLogin = !_isLogin),
                child: Text(
                  _isLogin
                      ? '¿No tienes cuenta? Regístrate →'
                      : '¿Ya tienes cuenta? Inicia sesión →',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.6),
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CustomAuthField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final IconData icon;
  final bool isPassword;
  final bool showPassword;
  final VoidCallback? onToggleVisibility;
  final TextInputType? keyboardType;

  const _CustomAuthField({
    required this.controller,
    required this.hint,
    required this.icon,
    this.isPassword = false,
    this.showPassword = false,
    this.onToggleVisibility,
    this.keyboardType,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.cardFill,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.cardStroke),
      ),
      child: TextField(
        controller: controller,
        obscureText: isPassword && !showPassword,
        keyboardType: keyboardType,
        style: const TextStyle(color: Colors.white, fontSize: 15),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(
            color: Colors.white.withValues(alpha: 0.3),
            fontSize: 15,
          ),
          prefixIcon: Icon(
            icon,
            color: Colors.white.withValues(alpha: 0.3),
            size: 20,
          ),
          suffixIcon: isPassword
              ? IconButton(
                  icon: Icon(
                    showPassword
                        ? Icons.visibility_rounded
                        : Icons.visibility_off_rounded,
                    color: Colors.white.withValues(alpha: 0.3),
                    size: 20,
                  ),
                  onPressed: onToggleVisibility,
                )
              : null,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
          ),
        ),
      ),
    );
  }
}

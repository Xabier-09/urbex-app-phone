import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../theme/app_colors.dart';
import 'main_wrapper.dart'; // Destination after onboarding

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  int _currentStep = 0;
  final PageController _pageController = PageController();
  bool _isLoading = false;

  String _explorerType = '';
  final List<String> _favoritePlaces = [];
  String _frequency = '';
  String _groupPreference = '';
  String _motivation = '';

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  final List<Map<String, dynamic>> _questions = [
    {
      'title': '¿Qué tipo de explorador eres?',
      'options': ['Principiante', 'Intermedio', 'Experto', 'Leyenda'],
    },
    {
      'title': '¿Cuáles son tus lugares favoritos?',
      'options': ['Fábricas AB', 'Hospitales', 'Túneles', 'Búnkers'],
    },
    {
      'title': '¿Con qué frecuencia exploras?',
      'options': ['Casi nunca', 'Mensual', 'Semanal', 'Todos los días'],
    },
    {
      'title': '¿Sueles ir solo o acompañado?',
      'options': ['Solo', 'En pareja', 'Grupo pequeño', 'Grupo grande'],
    },
    {
      'title': '¿Cuál es tu motivación principal?',
      'options': ['Fotografía', 'Adrenalina', 'Historia', 'Arte Urbano'],
    },
  ];

  void _selectOption(String option) {
    if (_currentStep == 0) _explorerType = option;
    if (_currentStep == 1) {
      setState(() {
        if (_favoritePlaces.contains(option)) {
          _favoritePlaces.remove(option);
        } else {
          _favoritePlaces.add(option);
        }
      });
      return;
    }
    if (_currentStep == 2) _frequency = option;
    if (_currentStep == 3) _groupPreference = option;
    if (_currentStep == 4) _motivation = option;

    if (_currentStep < _questions.length - 1) {
      setState(() => _currentStep++);
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _saveProfile();
    }
  }

  void _advanceFromFavorites() {
    if (_favoritePlaces.isEmpty) return;
    setState(() => _currentStep++);
    _pageController.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  Future<void> _saveProfile() async {
    if (_explorerType.isEmpty ||
        _frequency.isEmpty ||
        _groupPreference.isEmpty ||
        _motivation.isEmpty) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Por favor completa todos los campos'),
            backgroundColor: Colors.red,
          ),
        );
      }
      return;
    }

    setState(() => _isLoading = true);
    try {
      final userId = Supabase.instance.client.auth.currentUser?.id;
      if (userId == null) throw Exception('Usuario no autenticado');

      await Supabase.instance.client
          .from('user_profiles')
          .insert({
            'id': userId,
            'explorer_type': _explorerType,
            'favorite_places': _favoritePlaces,
            'frequency': _frequency,
            'group_preference': _groupPreference,
            'motivation': _motivation,
          })
          .timeout(const Duration(seconds: 10));

      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const MainWrapper()),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error guardando perfil: $e'),
            backgroundColor: AppColors.accentRed1,
          ),
        );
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
        child: Column(
          children: [
            // Progress Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              child: Row(
                children: List.generate(_questions.length, (index) {
                  return Expanded(
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      margin: EdgeInsets.only(
                        right: index == _questions.length - 1 ? 0 : 8,
                      ),
                      height: 4,
                      decoration: BoxDecoration(
                        color: index <= _currentStep
                            ? AppColors.accentBlue1
                            : Colors.white.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(2),
                        boxShadow: index <= _currentStep
                            ? [
                                BoxShadow(
                                  color: AppColors.accentBlue1.withValues(
                                    alpha: 0.5,
                                  ),
                                  blurRadius: 8,
                                ),
                              ]
                            : null,
                      ),
                    ),
                  );
                }),
              ),
            ),

            // Welcome Header
            const SizedBox(height: 20),
            Text(
              'Bienvenido a Urbex.',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                color: AppColors.accentBlue1,
              ),
            ),
            const SizedBox(height: 60),

            // Question Pager
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                physics:
                    const NeverScrollableScrollPhysics(), // Only code can scroll
                itemCount: _questions.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _questions[index]['title'],
                          style: Theme.of(context).textTheme.displayLarge
                              ?.copyWith(fontSize: 32, height: 1.2),
                        ),
                        const SizedBox(height: 40),

                        // Options
                        ...List.generate(
                          _questions[index]['options'].length,
                          (optIndex) => Padding(
                            padding: const EdgeInsets.only(bottom: 16),
                            child: _OnboardingOption(
                              text: _questions[index]['options'][optIndex],
                              isSelected: index == 1
                                  ? _favoritePlaces.contains(
                                      _questions[index]['options'][optIndex],
                                    )
                                  : false,
                              onTap: _isLoading
                                  ? () {}
                                  : () => _selectOption(
                                      _questions[index]['options'][optIndex],
                                    ),
                            ),
                          ),
                        ),
                        if (index == 1 && _favoritePlaces.isNotEmpty)
                          Padding(
                            padding: const EdgeInsets.only(top: 8),
                            child: GestureDetector(
                              onTap: _isLoading ? null : _advanceFromFavorites,
                              child: Container(
                                height: 56,
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: AppColors.accentBlue1,
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                alignment: Alignment.center,
                                child: const Text(
                                  'CONTINUAR',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        if (_isLoading)
                          const Center(
                            child: Padding(
                              padding: EdgeInsets.all(16.0),
                              child: CircularProgressIndicator(),
                            ),
                          ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OnboardingOption extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  final bool isSelected;

  const _OnboardingOption({
    required this.text,
    required this.onTap,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        width: double.infinity,
        decoration: BoxDecoration(
          color: AppColors.cardFill,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? AppColors.accentBlue1 : AppColors.cardStroke,
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                text,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            if (isSelected)
              const Icon(
                Icons.check_circle_rounded,
                color: AppColors.accentBlue1,
              ),
          ],
        ),
      ),
    );
  }
}

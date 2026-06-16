import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../theme/app_colors.dart';
import 'auth_screen.dart';
import 'main_wrapper.dart';
import 's1_welcome_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  int _currentStep = 0;
  final PageController _pageController = PageController();
  bool _isLoading = false;

  // Answers
  String _explorerType = '';
  final List<String> _favoritePlaces = [];
  String _frequency = '';
  String _groupPreference = '';
  final List<String> _motivations = [];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  // Question structure definitions
  final List<Map<String, dynamic>> _questions = [
    {
      'label': 'PREGUNTA 1 DE 5',
      'title': '¿Qué tipo de explorador eres?',
      'subtitle': 'Esto nos ayuda a personalizar tu experiencia.',
      'type': 'single',
      'options': [
        {
          'title': 'Principiante',
          'desc': 'Explorando mis primeras ruinas',
          'icon': Icons.directions_walk_rounded,
        },
        {
          'title': 'Intermedio',
          'desc': 'Tengo muchas salidas a mis espaldas',
          'icon': Icons.hiking_rounded,
        },
        {
          'title': 'Experto',
          'desc': 'Años de experiencia en exploración',
          'icon': Icons.military_tech_rounded,
        },
        {
          'title': 'Leyenda',
          'desc': 'Urbex es mi estilo de vida',
          'icon': Icons.auto_awesome_rounded,
        },
      ],
    },
    {
      'label': 'PREGUNTA 2 DE 5',
      'title': '¿Qué lugares te apasionan?',
      'subtitle': 'Selecciona todos los que quieras.',
      'type': 'multi_grid',
      'options': [
        {'title': 'Fábricas', 'emoji': '🏭'},
        {'title': 'Hospitales', 'emoji': '🏥'},
        {'title': 'Iglesias', 'emoji': '⛪'},
        {'title': 'Bunkers', 'emoji': '⚔️'},
        {'title': 'Escuelas', 'emoji': '🏫'},
        {'title': 'Mansiones', 'emoji': '🏰'},
      ],
    },
    {
      'label': 'PREGUNTA 3 DE 5',
      'title': '¿Con qué frecuencia exploras?',
      'subtitle': 'Sin presión, ¡aquí no juzgamos a nadie!',
      'type': 'single',
      'options': [
        {
          'title': 'Primera vez',
          'desc': 'Esto es completamente nuevo para mí',
          'icon': Icons.spa_rounded,
        },
        {
          'title': 'Ocasionalmente',
          'desc': 'Unas pocas veces al año',
          'icon': Icons.calendar_month_rounded,
        },
        {
          'title': 'Regularmente',
          'desc': 'Casi todos los fines de semana',
          'icon': Icons.event_repeat_rounded,
        },
        {
          'title': 'Obsesionado',
          'desc': 'Urbex es mi estilo de vida completo',
          'icon': Icons.local_fire_department_rounded,
        },
      ],
    },
    {
      'label': 'PREGUNTA 4 DE 5',
      'title': '¿Cómo prefieres explorar?',
      'subtitle': 'Encuentra compañeros con tus mismas preferencias.',
      'type': 'single',
      'options': [
        {
          'title': 'En solitario',
          'desc': 'Libertad total, mis propios ritmos',
          'icon': Icons.person_rounded,
        },
        {
          'title': 'En pareja',
          'desc': 'Más seguro y divertido con dos',
          'icon': Icons.favorite_rounded,
        },
        {
          'title': 'Grupo pequeño',
          'desc': '3 a 5 personas, la combinación perfecta',
          'icon': Icons.group_rounded,
        },
        {
          'title': 'Gran expedición',
          'desc': 'Cuantos más, mejor. Gran equipo',
          'icon': Icons.groups_rounded,
        },
      ],
    },
    {
      'label': 'PREGUNTA 5 DE 5',
      'title': '¿Qué te motiva a explorar?',
      'subtitle': 'Puedes elegir más de una opción.',
      'type': 'multi_list',
      'options': [
        {
          'title': 'Fotografía',
          'desc': 'Capturar belleza en lo abandonado',
          'icon': Icons.photo_camera_rounded,
        },
        {
          'title': 'Historia y Patrimonio',
          'desc': 'Rescatar historias del olvido',
          'icon': Icons.history_edu_rounded,
        },
        {
          'title': 'Adrenalina',
          'desc': 'Superar mis propios límites',
          'icon': Icons.bolt_rounded,
        },
        {
          'title': 'Arte Urbano',
          'desc': 'Graffiti, instalaciones y expresión libre',
          'icon': Icons.palette_rounded,
        },
        {
          'title': 'Documentar',
          'desc': 'Video, relatos y reportajes',
          'icon': Icons.video_camera_back_rounded,
        },
      ],
    },
  ];

  bool _isNextEnabled() {
    if (_currentStep == 0) return _explorerType.isNotEmpty;
    if (_currentStep == 1) return _favoritePlaces.isNotEmpty;
    if (_currentStep == 2) return _frequency.isNotEmpty;
    if (_currentStep == 3) return _groupPreference.isNotEmpty;
    if (_currentStep == 4) return _motivations.isNotEmpty;
    return false;
  }

  void _onOptionSelected(String title) {
    setState(() {
      if (_currentStep == 0) {
        _explorerType = title;
      } else if (_currentStep == 1) {
        if (_favoritePlaces.contains(title)) {
          _favoritePlaces.remove(title);
        } else {
          _favoritePlaces.add(title);
        }
      } else if (_currentStep == 2) {
        _frequency = title;
      } else if (_currentStep == 3) {
        _groupPreference = title;
      } else if (_currentStep == 4) {
        if (_motivations.contains(title)) {
          _motivations.remove(title);
        } else {
          _motivations.add(title);
        }
      }
    });
  }

  void _goBack() {
    if (_currentStep > 0) {
      setState(() => _currentStep--);
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _goNext() {
    if (!_isNextEnabled()) return;

    if (_currentStep < _questions.length - 1) {
      setState(() => _currentStep++);
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _finishOnboarding();
    }
  }

  Future<void> _finishOnboarding() async {
    final user = Supabase.instance.client.auth.currentUser;
    if (user == null) {
      // User is not authenticated yet. Navigate to register screen passing data
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => AuthScreen(
            isLogin: false,
            onboardingData: {
              'explorer_type': _explorerType,
              'favorite_places': _favoritePlaces,
              'frequency': _frequency,
              'group_preference': _groupPreference,
              'motivation': _motivations.join(', '),
            },
          ),
        ),
      );
    } else {
      // User is already logged in, save profile immediately
      _saveProfile(user.id);
    }
  }

  Future<void> _saveProfile(String userId) async {
    setState(() => _isLoading = true);
    try {
      await Supabase.instance.client
          .from('user_profiles')
          .insert({
            'id': userId,
            'explorer_type': _explorerType,
            'favorite_places': _favoritePlaces,
            'frequency': _frequency,
            'group_preference': _groupPreference,
            'motivation': _motivations.join(', '),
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
            // Top App Bar / Progress Bar
            Padding(
              padding: const EdgeInsets.only(left: 8, right: 20, top: 16, bottom: 8),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
                    onPressed: _currentStep > 0 ? _goBack : () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => WelcomeScreen()),
                      );
                    },
                  ),
                  Expanded(
                    child: Row(
                      children: List.generate(_questions.length, (index) {
                        final isActive = index <= _currentStep;
                        return Expanded(
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            height: 4,
                            decoration: BoxDecoration(
                              color: isActive
                                  ? AppColors.accentBlue1
                                  : Colors.white.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(2),
                              boxShadow: isActive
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
                ],
              ),
            ),

            // Question content PageView
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _questions.length,
                itemBuilder: (context, qIndex) {
                  final question = _questions[qIndex];
                  final isGrid = question['type'] == 'multi_grid';
                  final isMultiList = question['type'] == 'multi_list';

                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 16),
                        Text(
                          question['label'],
                          style: const TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            color: AppColors.accentBlue1,
                            letterSpacing: 1.0,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          question['title'],
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                            height: 1.2,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          question['subtitle'],
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            color: Colors.white.withValues(alpha: 0.4),
                          ),
                        ),
                        const SizedBox(height: 28),

                        // Options Area
                        Expanded(
                          child: isGrid
                              ? GridView.builder(
                                  physics: const BouncingScrollPhysics(),
                                  gridDelegate:
                                      const SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    mainAxisSpacing: 12,
                                    crossAxisSpacing: 12,
                                    childAspectRatio: 1.5,
                                  ),
                                  itemCount: question['options'].length,
                                  itemBuilder: (context, optIndex) {
                                    final option = question['options'][optIndex];
                                    final title = option['title'] as String;
                                    final emoji = option['emoji'] as String;
                                    final isSelected =
                                        _favoritePlaces.contains(title);

                                    return InkWell(
                                      onTap: () => _onOptionSelected(title),
                                      borderRadius: BorderRadius.circular(16),
                                      child: AnimatedContainer(
                                        duration: const Duration(milliseconds: 200),
                                        decoration: BoxDecoration(
                                          color: isSelected
                                              ? AppColors.accentBlue1
                                                  .withValues(alpha: 0.1)
                                              : AppColors.cardFill,
                                          borderRadius: BorderRadius.circular(16),
                                          border: Border.all(
                                            color: isSelected
                                                ? AppColors.accentBlue1
                                                : AppColors.cardStroke,
                                            width: isSelected ? 2 : 1,
                                          ),
                                          boxShadow: isSelected
                                              ? [
                                                  BoxShadow(
                                                    color: AppColors.accentBlue1
                                                        .withValues(alpha: 0.2),
                                                    blurRadius: 8,
                                                  )
                                                ]
                                              : null,
                                        ),
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Text(
                                              emoji,
                                              style: const TextStyle(fontSize: 26),
                                            ),
                                            const SizedBox(height: 8),
                                            Text(
                                              title,
                                              style: TextStyle(
                                                fontSize: 14,
                                                fontWeight: isSelected
                                                    ? FontWeight.w700
                                                    : FontWeight.w500,
                                                color: isSelected
                                                    ? Colors.white
                                                    : Colors.white
                                                        .withValues(alpha: 0.8),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  },
                                )
                              : ListView.builder(
                                  physics: const BouncingScrollPhysics(),
                                  itemCount: question['options'].length,
                                  itemBuilder: (context, optIndex) {
                                    final option = question['options'][optIndex];
                                    final title = option['title'] as String;
                                    final desc = option['desc'] as String;
                                    final icon = option['icon'] as IconData;

                                    bool isSelected = false;
                                    if (qIndex == 0) {
                                      isSelected = _explorerType == title;
                                    } else if (qIndex == 2) {
                                      isSelected = _frequency == title;
                                    } else if (qIndex == 3) {
                                      isSelected = _groupPreference == title;
                                    } else if (isMultiList) {
                                      isSelected = _motivations.contains(title);
                                    }

                                    return Padding(
                                      padding: const EdgeInsets.only(bottom: 12),
                                      child: InkWell(
                                        onTap: () => _onOptionSelected(title),
                                        borderRadius: BorderRadius.circular(16),
                                        child: AnimatedContainer(
                                          duration: const Duration(milliseconds: 200),
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 16,
                                            vertical: 14,
                                          ),
                                          decoration: BoxDecoration(
                                            color: AppColors.cardFill,
                                            borderRadius: BorderRadius.circular(16),
                                            border: Border.all(
                                              color: isSelected
                                                  ? AppColors.accentBlue1
                                                  : AppColors.cardStroke,
                                              width: isSelected ? 2 : 1,
                                            ),
                                            boxShadow: isSelected
                                                ? [
                                                    BoxShadow(
                                                      color: AppColors.accentBlue1
                                                          .withValues(alpha: 0.15),
                                                      blurRadius: 8,
                                                    )
                                                  ]
                                                : null,
                                          ),
                                          child: Row(
                                            children: [
                                              // Icon Badge
                                              Container(
                                                width: 44,
                                                height: 44,
                                                decoration: BoxDecoration(
                                                  color: isSelected
                                                      ? AppColors.accentBlue1
                                                      : Colors.white
                                                          .withValues(alpha: 0.05),
                                                  shape: BoxShape.circle,
                                                ),
                                                child: Icon(
                                                  icon,
                                                  size: 22,
                                                  color: Colors.white,
                                                ),
                                              ),
                                              const SizedBox(width: 16),
                                              Expanded(
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      title,
                                                      style: TextStyle(
                                                        fontSize: 16,
                                                        fontWeight: FontWeight.w700,
                                                        color: isSelected
                                                            ? AppColors.accentBlue1
                                                            : Colors.white,
                                                      ),
                                                    ),
                                                    const SizedBox(height: 2),
                                                    Text(
                                                      desc,
                                                      style: TextStyle(
                                                        fontSize: 12,
                                                        fontWeight:
                                                            FontWeight.w400,
                                                        color: isSelected
                                                            ? Colors.white
                                                                .withValues(
                                                                    alpha: 0.8)
                                                            : Colors.white
                                                                .withValues(
                                                                    alpha: 0.4),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              if (isSelected)
                                                const Icon(
                                                  Icons.check_circle_rounded,
                                                  color: AppColors.accentBlue1,
                                                  size: 22,
                                                ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            // Bottom Navigation CTA Button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
              child: AnimatedOpacity(
                opacity: _isNextEnabled() ? 1.0 : 0.5,
                duration: const Duration(milliseconds: 200),
                child: InkWell(
                  onTap: _isNextEnabled() && !_isLoading ? _goNext : null,
                  borderRadius: BorderRadius.circular(30),
                  child: Container(
                    height: 58,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      gradient: _isNextEnabled()
                          ? AppColors.primaryGradient
                          : null,
                      color: _isNextEnabled() ? null : AppColors.cardFill,
                      border: _isNextEnabled()
                          ? null
                          : Border.all(color: AppColors.cardStroke),
                      boxShadow: _isNextEnabled()
                          ? [
                              BoxShadow(
                                color: AppColors.accentBlue1.withValues(
                                  alpha: 0.3,
                                ),
                                blurRadius: 16,
                                offset: const Offset(0, 6),
                              ),
                            ]
                          : null,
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
                                  _currentStep == _questions.length - 1
                                      ? '¡Crear mi cuenta!'
                                      : 'Siguiente',
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.white,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Icon(
                                  _currentStep == _questions.length - 1
                                      ? Icons.rocket_launch_rounded
                                      : Icons.arrow_forward_rounded,
                                  size: 20,
                                  color: Colors.white,
                                ),
                              ],
                            ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import 'user_search_screen.dart';

class ChatsScreen extends StatelessWidget {
  const ChatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: AppColors.backgroundDark,
        appBar: AppBar(
          backgroundColor: AppColors.backgroundDark,
          elevation: 0,
          title: const Text(
            'Chats',
            style: TextStyle(
              fontWeight: FontWeight.w800,
              fontSize: 28,
              color: Colors.white,
            ),
          ),
          centerTitle: false,
          actions: [
            IconButton(
              icon: const Icon(Icons.edit_square, size: 20),
              onPressed: () {},
            ),
            IconButton(
              icon: const Icon(Icons.search_rounded, size: 20),
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => const UserSearchScreen(),
                  ),
                );
              },
            ),
          ],
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(50),
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              height: 44,
              decoration: BoxDecoration(
                color: AppColors.cardFill,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: AppColors.cardStroke),
              ),
              child: TabBar(
                dividerColor: Colors.transparent,
                indicator: BoxDecoration(
                  borderRadius: BorderRadius.circular(22),
                  color: AppColors.accentBlue1,
                ),
                indicatorSize: TabBarIndicatorSize.tab,
                labelColor: Colors.white,
                unselectedLabelColor: Colors.white.withValues(alpha: 0.44),
                labelStyle: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 13,
                ),
                tabs: const [
                  Tab(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.chat_bubble_rounded, size: 14),
                        SizedBox(width: 6),
                        Text('Mensajes'),
                      ],
                    ),
                  ),
                  Tab(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.smart_toy_rounded, size: 14),
                        SizedBox(width: 6),
                        Text('Bots'),
                      ],
                    ),
                  ),
                  Tab(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.forum_rounded, size: 14),
                        SizedBox(width: 6),
                        Text('Foros'),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        body: const TabBarView(
          children: [
            // Tab 1: Mensajes
            _ChatList(),
            // Tab 2: Bots
            _BotsList(),
            // Tab 3: Foros
            _ForosView(),
          ],
        ),
      ),
    );
  }
}

// 1. CHAT MESSAGES LIST
class _ChatList extends StatelessWidget {
  const _ChatList();

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> chats = [
      {
        'name': 'Alex Vargas',
        'initials': 'AV',
        'msg': '¿Vamos el sábado a la fábrica?',
        'time': '18:04',
        'unread': 3,
        'isGroup': false,
      },
      {
        'name': 'Sara Mendez',
        'initials': 'SM',
        'msg': 'Las fotos del hospital quedaron brutales',
        'time': 'Ayer',
        'unread': 0,
        'isGroup': false,
      },
      {
        'name': 'Explorers Madrid 🗺️',
        'initials': '',
        'msg': 'Carlos: nuevo spot en Vallecas 🔥',
        'time': 'Lun',
        'unread': 12,
        'isGroup': true,
      },
      {
        'name': 'Paula González',
        'initials': 'PG',
        'msg': '📸 img_iglesia_gotika.jpg',
        'time': 'Dom',
        'unread': 0,
        'isGroup': false,
      },
      {
        'name': 'Javi Ruiz',
        'initials': 'JR',
        'msg': 'Confirmado, entramos por la parte del...',
        'time': 'Vie',
        'unread': 0,
        'isGroup': false,
      },
    ];

    return ListView.separated(
      padding: const EdgeInsets.only(top: 16, bottom: 100),
      itemCount: chats.length,
      separatorBuilder: (context, index) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Divider(color: Colors.white.withValues(alpha: 0.05), height: 1),
      ),
      itemBuilder: (context, index) {
        final chat = chats[index];
        final bool hasUnread = chat['unread'] > 0;

        return ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
          leading: Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.cardFill,
              border: Border.all(
                color: hasUnread ? AppColors.accentBlue1 : AppColors.cardStroke,
                width: 1.5,
              ),
              gradient: chat['isGroup'] ? AppColors.primaryGradient : null,
            ),
            child: Center(
              child: chat['isGroup']
                  ? const Icon(Icons.group_rounded, color: Colors.white, size: 24)
                  : Text(
                      chat['initials'],
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                      ),
                    ),
            ),
          ),
          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                chat['name'],
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 15,
                ),
              ),
              Text(
                chat['time'],
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.4),
                  fontSize: 12,
                ),
              ),
            ],
          ),
          subtitle: Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    chat['msg'],
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: hasUnread
                          ? Colors.white
                          : Colors.white.withValues(alpha: 0.5),
                      fontWeight: hasUnread ? FontWeight.w500 : FontWeight.w400,
                      fontSize: 13,
                    ),
                  ),
                ),
                if (hasUnread)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.accentBlue1,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      '${chat['unread']}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        fontSize: 11,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// 2. BOTS LIST
class _BotsList extends StatelessWidget {
  const _BotsList();

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> bots = [
      {
        'name': 'UrbexAI Assistant',
        'desc': 'Tu guía inteligente. Busca spots, evalúa riesgos y planifica rutas.',
        'icon': Icons.smart_toy_rounded,
        'isPro': true,
        'iconBg': AppColors.accentBlue1,
      },
      {
        'name': 'Mapa Bot',
        'desc': 'Encuentra y valida spots cercanos a ti',
        'icon': Icons.map_rounded,
        'isPro': false,
        'iconBg': AppColors.accentGreen1,
      },
      {
        'name': 'Safety Bot',
        'desc': 'Consejos de seguridad antes de explorar',
        'icon': Icons.shield_rounded,
        'isPro': false,
        'iconBg': AppColors.accentRed1,
      },
      {
        'name': 'Historia Bot',
        'desc': 'Investiga el pasado de cada lugar',
        'icon': Icons.history_edu_rounded,
        'isPro': false,
        'iconBg': AppColors.accentOrange1,
      },
      {
        'name': 'Photo Bot',
        'desc': 'Edita y mejora tus fotos de exploración',
        'icon': Icons.photo_camera_rounded,
        'isPro': false,
        'iconBg': Colors.purpleAccent,
      },
    ];

    return ListView.builder(
      padding: const EdgeInsets.only(top: 16, bottom: 100),
      itemCount: bots.length + 1,
      itemBuilder: (context, index) {
        if (index == 0) {
          return const Padding(
            padding: EdgeInsets.only(left: 20, top: 12, bottom: 12),
            child: Text(
              'ASISTENTES IA',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: Colors.white30,
                letterSpacing: 1.2,
              ),
            ),
          );
        }

        final bot = bots[index - 1];
        final bool isPro = bot['isPro'];

        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: isPro
                ? AppColors.accentBlue1.withValues(alpha: 0.05)
                : AppColors.cardFill,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: isPro
                  ? AppColors.accentBlue1.withValues(alpha: 0.3)
                  : AppColors.cardStroke,
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Bot Avatar
              Container(
                width: isPro ? 54 : 46,
                height: isPro ? 54 : 46,
                decoration: BoxDecoration(
                  color: bot['iconBg'].withValues(alpha: 0.2),
                  shape: BoxShape.circle,
                  border: Border.all(color: bot['iconBg'], width: 1.5),
                ),
                child: Icon(
                  bot['icon'],
                  color: bot['iconBg'],
                  size: isPro ? 28 : 22,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          bot['name'],
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            fontSize: 15,
                          ),
                        ),
                        if (isPro) ...[
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.accentBlue1,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: const Text(
                              'PRO',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                                fontSize: 9,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      bot['desc'],
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.6),
                        fontSize: 12,
                        height: 1.3,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

// 3. FORUMS LIST VIEW
class _ForosView extends StatefulWidget {
  const _ForosView();

  @override
  State<_ForosView> createState() => _ForosViewState();
}

class _ForosViewState extends State<_ForosView> {
  String _selectedCategory = 'Todo';

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> threads = [
      {
        'category': 'RUTAS',
        'color': AppColors.accentBlue1,
        'time': '2h',
        'title': 'Fábrica Ford en Leganés — entrada segura por el norte ✅',
        'author': 'Alex Vargas',
        'initials': 'AV',
        'likes': '48',
        'comments': '23',
      },
      {
        'category': 'SEGURIDAD',
        'color': AppColors.accentRed1,
        'time': '5h',
        'title': '⚠️ Policía regularmente en Hospital Sur — evitad los martes',
        'author': 'Sara Mendez',
        'initials': 'SM',
        'likes': '87',
        'comments': '41',
      },
      {
        'category': 'TÉCNICA',
        'color': AppColors.accentOrange1,
        'time': 'Ayer',
        'title': 'Guía completa: cómo fotografiar sin flash en interiores oscuros',
        'author': 'Javi Ruiz',
        'initials': 'JR',
        'likes': '124',
        'comments': '67',
      },
    ];

    // Filter threads
    final filteredThreads = _selectedCategory == 'Todo'
        ? threads
        : threads
            .where((t) =>
                t['category'].toLowerCase() == _selectedCategory.toLowerCase())
            .toList();

    return Column(
      children: [
        // Category chips
        Padding(
          padding: const EdgeInsets.only(left: 20, right: 20, top: 16, bottom: 8),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _ForumChip(
                  label: 'Todo',
                  isSelected: _selectedCategory == 'Todo',
                  onTap: () => setState(() => _selectedCategory = 'Todo'),
                ),
                const SizedBox(width: 8),
                _ForumChip(
                  label: 'Rutas',
                  isSelected: _selectedCategory == 'Rutas',
                  onTap: () => setState(() => _selectedCategory = 'Rutas'),
                ),
                const SizedBox(width: 8),
                _ForumChip(
                  label: 'Seguridad',
                  isSelected: _selectedCategory == 'Seguridad',
                  onTap: () => setState(() => _selectedCategory = 'Seguridad'),
                ),
                const SizedBox(width: 8),
                _ForumChip(
                  label: 'Técnica',
                  isSelected: _selectedCategory == 'Técnica',
                  onTap: () => setState(() => _selectedCategory = 'Técnica'),
                ),
              ],
            ),
          ),
        ),

        // Threads list
        Expanded(
          child: filteredThreads.isEmpty
              ? const Center(
                  child: Text(
                    'No hay temas en esta categoría.',
                    style: TextStyle(color: Colors.white30),
                  ),
                )
              : ListView.separated(
                  padding: const EdgeInsets.only(top: 12, bottom: 100),
                  itemCount: filteredThreads.length,
                  separatorBuilder: (context, index) => Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Divider(
                      color: Colors.white.withValues(alpha: 0.05),
                      height: 1,
                    ),
                  ),
                  itemBuilder: (context, index) {
                    final thread = filteredThreads[index];

                    return Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 12,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Top info: category & timestamp
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: thread['color'].withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Text(
                                  thread['category'],
                                  style: TextStyle(
                                    color: thread['color'],
                                    fontSize: 10,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              Text(
                                thread['time'],
                                style: TextStyle(
                                  color: Colors.white.withValues(alpha: 0.3),
                                  fontSize: 11,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),

                          // Title
                          Text(
                            thread['title'],
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              height: 1.3,
                            ),
                          ),
                          const SizedBox(height: 14),

                          // Footer metadata: Author, likes, comments
                          Row(
                            children: [
                              // Author avatar
                              Container(
                                width: 22,
                                height: 22,
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: AppColors.primaryGradient,
                                ),
                                child: Center(
                                  child: Text(
                                    thread['initials'],
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w800,
                                      fontSize: 9,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                thread['author'],
                                style: TextStyle(
                                  color: Colors.white.withValues(alpha: 0.5),
                                  fontSize: 12,
                                ),
                              ),
                              const Spacer(),

                              // Likes
                              Icon(
                                Icons.thumb_up_rounded,
                                size: 13,
                                color: Colors.white.withValues(alpha: 0.3),
                              ),
                              const SizedBox(width: 4),
                              Text(
                                thread['likes'],
                                style: TextStyle(
                                  color: Colors.white.withValues(alpha: 0.3),
                                  fontSize: 12,
                                ),
                              ),
                              const SizedBox(width: 16),

                              // Comments
                              Icon(
                                Icons.chat_bubble_rounded,
                                size: 13,
                                color: Colors.white.withValues(alpha: 0.3),
                              ),
                              const SizedBox(width: 4),
                              Text(
                                thread['comments'],
                                style: TextStyle(
                                  color: Colors.white.withValues(alpha: 0.3),
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }
}

class _ForumChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _ForumChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.accentBlue1.withValues(alpha: 0.15) : AppColors.cardFill,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? AppColors.accentBlue1 : AppColors.cardStroke,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? AppColors.accentBlue1 : Colors.white.withValues(alpha: 0.6),
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
            fontSize: 12,
          ),
        ),
      ),
    );
  }
}

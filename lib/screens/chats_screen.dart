import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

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
            style: TextStyle(fontWeight: FontWeight.w700),
          ),
          centerTitle: false,
          actions: [
            IconButton(
              icon: const Icon(Icons.add_circle_outline_rounded),
              onPressed: () {},
            ),
          ],
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(50),
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                color: AppColors.cardFill,
                borderRadius: BorderRadius.circular(25),
                border: Border.all(color: AppColors.cardStroke),
              ),
              child: TabBar(
                dividerColor: Colors.transparent,
                indicator: BoxDecoration(
                  borderRadius: BorderRadius.circular(25),
                  color: AppColors.accentBlue1,
                ),
                indicatorSize: TabBarIndicatorSize.tab,
                labelColor: Colors.white,
                unselectedLabelColor: AppColors.textMuted,
                labelStyle: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
                tabs: const [
                  Tab(text: 'Mensajes'),
                  Tab(text: 'Bots'),
                  Tab(text: 'Foros'),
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
            Center(
              child: Text(
                'Bots de IA y Asistentes',
                style: TextStyle(color: AppColors.textMuted),
              ),
            ),
            // Tab 3: Foros
            Center(
              child: Text(
                'Foros de Exploración',
                style: TextStyle(color: AppColors.textMuted),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ChatList extends StatelessWidget {
  const _ChatList();

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.only(
        top: 20,
        bottom: 100,
      ), // padding for floating nav
      itemCount: 8,
      itemBuilder: (context, index) {
        final hasUnread = index == 0 || index == 2;
        return ListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 6,
          ),
          leading: Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.cardFill,
              border: Border.all(
                color: hasUnread ? AppColors.accentBlue1 : AppColors.cardStroke,
              ),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(25),
              child: Image.network(
                'https://images.unsplash.com/photo-1542451313056-b7c8e626645f?q=80&w=200',
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: Colors.grey[800] ?? Colors.grey,
                    child: const Icon(Icons.person),
                  );
                },
              ),
            ),
          ),
          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Usuario ${index + 1}',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 15,
                ),
              ),
              Text(
                '1${index + 2}:00',
                style: TextStyle(
                  color: hasUnread
                      ? AppColors.accentBlue1
                      : AppColors.textMuted,
                  fontSize: 12,
                ),
              ),
            ],
          ),
          subtitle: Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(
              '¿Te apuntas a la expedición del sanatorio el viernes?',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: hasUnread ? Colors.white : AppColors.textMuted,
                fontWeight: hasUnread ? FontWeight.w500 : FontWeight.w400,
              ),
            ),
          ),
        );
      },
    );
  }
}

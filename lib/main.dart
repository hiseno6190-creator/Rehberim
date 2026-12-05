import 'package:flutter/material.dart';

void main() {
  runApp(const RehberimApp());
}

class RehberimApp extends StatelessWidget {
  const RehberimApp({super.key});

  @override
  Widget build(BuildContext context) {
    const navy = Color(0xFF17345C);
    const blue = Color(0xFF3478C8);

    return MaterialApp(
      title: 'Rehberim',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: blue),
        scaffoldBackgroundColor: const Color(0xFFF4F7FC),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFF4F7FC),
          foregroundColor: navy,
          elevation: 0,
        ),
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
      ),
      home: const WelcomePage(),
    );
  }
}

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    const navy = Color(0xFF17345C);
    const blue = Color(0xFF3478C8);

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(22, 28, 22, 28),
          children: [
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [navy, Color(0xFF2D65A5)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(28),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 58,
                    height: 58,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.16),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: const Icon(
                      Icons.school_rounded,
                      color: Colors.white,
                      size: 34,
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Rehberim',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Eğitim yolculuğunda birlikte ilerleyelim.',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.88),
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 22),
                  const Text(
                    'PLANLA  •  ÇALIŞ  •  TAKİP ET  •  GELİŞ',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      letterSpacing: 1.1,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            const Text(
              'Rehberim’e hoş geldin',
              style: TextStyle(
                color: navy,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Devam etmek için uygulamadaki rolünü seç.',
              style: TextStyle(
                color: Color(0xFF68778D),
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 18),
            const RoleCard(
              title: 'Öğretmen / Eğitim Koçu',
              subtitle: 'Öğrencilerini, derslerini ve gelişimlerini yönet.',
              icon: Icons.person_rounded,
              color: blue,
            ),
            const RoleCard(
              title: 'Öğrenci',
              subtitle: 'Programını, ödevlerini ve hedeflerini takip et.',
              icon: Icons.backpack_rounded,
              color: Color(0xFF249B83),
            ),
            const RoleCard(
              title: 'Veli',
              subtitle: 'Çocuğunun eğitim sürecini ve ilerlemesini izle.',
              icon: Icons.family_restroom_rounded,
              color: Color(0xFF9A70C8),
            ),
            const SizedBox(height: 18),
            const Center(
              child: Text(
                'İlk sürüm • Geliştirme aşamasında',
                style: TextStyle(
                  color: Color(0xFF98A3B3),
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class RoleCard extends StatelessWidget {
  const RoleCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    super.key,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(
                'Bu bölüm sonraki geliştirme aşamasında açılacak.',
              ),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(17),
          child: Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(icon, color: color, size: 28),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: Color(0xFF243B5A),
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        color: Color(0xFF758297),
                        fontSize: 12,
                        height: 1.35,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.chevron_right_rounded,
                color: Color(0xFF9AA7B8),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

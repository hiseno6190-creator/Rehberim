
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const RehberimApp());
}

const navy = Color(0xFF17345C);
const blue = Color(0xFF3478C8);
const backgroundColor = Color(0xFFF4F7FC);
const studentsStorageKey = 'rehberim_students_v1';

class RehberimApp extends StatelessWidget {
  const RehberimApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rehberim',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: blue),
        scaffoldBackgroundColor: backgroundColor,
        appBarTheme: const AppBarTheme(
          backgroundColor: backgroundColor,
          foregroundColor: navy,
          elevation: 0,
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
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(22),
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [navy, Color(0xFF2D65A5)],
                ),
                borderRadius: BorderRadius.circular(28),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.school_rounded,
                      color: Colors.white, size: 48),
                  SizedBox(height: 22),
                  Text(
                    'Rehberim',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Eğitim yolculuğunda birlikte ilerleyelim.',
                    style: TextStyle(color: Colors.white, fontSize: 15),
                  ),
                  SizedBox(height: 22),
                  Text(
                    'PLANLA • ÇALIŞ • TAKİP ET • GELİŞ',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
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
              'Devam etmek için rolünü seç.',
              style: TextStyle(color: Colors.blueGrey),
            ),
            const SizedBox(height: 20),
            RoleCard(
              title: 'Öğretmen / Eğitim Koçu',
              subtitle: 'Öğrencilerini ve gelişimlerini yönet.',
              icon: Icons.person,
              color: blue,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const TeacherDashboard(),
                  ),
                );
              },
            ),
            RoleCard(
              title: 'Öğrenci',
              subtitle: 'Programını ve hedeflerini takip et.',
              icon: Icons.backpack,
              color: const Color(0xFF249B83),
              onTap: () => showComingSoon(context),
            ),
            RoleCard(
              title: 'Veli',
              subtitle: 'Çocuğunun eğitim sürecini izle.',
              icon: Icons.family_restroom,
              color: const Color(0xFF9A70C8),
              onTap: () => showComingSoon(context),
            ),
            const SizedBox(height: 20),
            const Center(
              child: Text(
                'İlk sürüm • Geliştirme aşamasında',
                style: TextStyle(color: Colors.blueGrey, fontSize: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

void showComingSoon(BuildContext context) {
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text('Bu bölüm sonraki aşamada açılacak.'),
    ),
  );
}

class RoleCard extends StatelessWidget {
  const RoleCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.onTap,
    super.key,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        contentPadding: const EdgeInsets.all(14),
        leading: CircleAvatar(
          radius: 26,
          backgroundColor: color.withValues(alpha: 0.12),
          child: Icon(icon, color: color),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: navy,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 5),
          child: Text(subtitle),
        ),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}

class Student {
  Student({
    required this.name,
    required this.grade,
  });

  final String name;
  final String grade;

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'grade': grade,
    };
  }

  factory Student.fromJson(Map<String, dynamic> json) {
    return Student(
      name: json['name'] as String,
      grade: json['grade'] as String,
    );
  }
}

class TeacherDashboard extends StatefulWidget {
  const TeacherDashboard({super.key});

  @override
  State<TeacherDashboard> createState() => _TeacherDashboardState();
}

class _TeacherDashboardState extends State<TeacherDashboard> {
  List<Student> students = [];
  bool isLoading = true;
  bool isSaving = false;

  @override
  void initState() {
    super.initState();
    loadStudents();
  }

  Future<void> loadStudents() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedData = prefs.getString(studentsStorageKey);

      if (savedData != null) {
        final List<dynamic> decoded = jsonDecode(savedData);

        final loadedStudents = decoded.map((item) {
          return Student.fromJson(
            Map<String, dynamic>.from(item as Map),
          );
        }).toList();

        if (mounted) {
          setState(() {
            students = loadedStudents;
          });
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Öğrenci kayıtları okunamadı.'),
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  Future<bool> saveStudents(List<Student> list) async {
    try {
      final prefs = await SharedPreferences.getInstance();

      final encodedData = jsonEncode(
        list.map((student) => student.toJson()).toList(),
      );

      return await prefs.setString(
        studentsStorageKey,
        encodedData,
      );
    } catch (e) {
      return false;
    }
  }

  Future<void> addStudent() async {
    final nameController = TextEditingController();
    final gradeController = TextEditingController();

    final student = await showDialog<Student>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Yeni öğrenci ekle'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: 'Öğrenci adı soyadı',
                  prefixIcon: Icon(Icons.person_outline),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: gradeController,
                decoration: const InputDecoration(
                  labelText: 'Sınıfı (Örn. 8. sınıf)',
                  prefixIcon: Icon(Icons.school_outlined),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Vazgeç'),
            ),
            FilledButton(
              onPressed: () {
                final name = nameController.text.trim();
                final grade = gradeController.text.trim();

                if (name.isEmpty || grade.isEmpty) return;

                Navigator.pop(
                  dialogContext,
                  Student(name: name, grade: grade),
                );
              },
              child: const Text('Öğrenciyi ekle'),
            ),
          ],
        );
      },
    );

    nameController.dispose();
    gradeController.dispose();

    if (student == null || !mounted) return;

    setState(() {
      isSaving = true;
    });

    final updatedStudents = [...students, student];
    final saved = await saveStudents(updatedStudents);

    if (!mounted) return;

    if (saved) {
      setState(() {
        students = updatedStudents;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Öğrenci başarıyla kaydedildi.'),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Kayıt yapılamadı. Tekrar deneyin.'),
        ),
      );
    }

    setState(() {
      isSaving = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Öğretmen Paneli',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: isLoading || isSaving ? null : addStudent,
        icon: const Icon(Icons.person_add_alt_1),
        label: const Text('Öğrenci ekle'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 10, 18, 100),
          children: [
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [navy, Color(0xFF3478C8)],
                ),
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.waving_hand,
                      color: Colors.white, size: 30),
                  SizedBox(height: 14),
                  Text(
                    'Hoş geldiniz, Öğretmenim',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 7),
                  Text(
                    'Eğitim çalışmalarınızın genel görünümü.',
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            const Text(
              'Genel durum',
              style: TextStyle(
                color: navy,
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 14),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.45,
              children: [
                SummaryCard(
                  title: 'Öğrencilerim',
                  value: '${students.length}',
                  icon: Icons.people_alt_outlined,
                  color: blue,
                ),
                const SummaryCard(
                  title: 'Aktif planlar',
                  value: '0',
                  icon: Icons.calendar_month,
                  color: Color(0xFF249B83),
                ),
                const SummaryCard(
                  title: 'Bekleyen görevler',
                  value: '0',
                  icon: Icons.assignment_outlined,
                  color: Color(0xFFB18419),
                ),
                const SummaryCard(
                  title: 'Genel ilerleme',
                  value: '—',
                  icon: Icons.trending_up,
                  color: Color(0xFF9062C0),
                ),
              ],
            ),
            const SizedBox(height: 26),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Öğrencilerim',
                  style: TextStyle(
                    color: navy,
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  '${students.length} öğrenci',
                  style: const TextStyle(color: Colors.blueGrey),
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (isLoading)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(24),
                  child: CircularProgressIndicator(),
                ),
              )
            else if (students.isEmpty)
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Column(
                  children: [
                    Icon(
                      Icons.people_outline,
                      size: 48,
                      color: Color(0xFF8DA3BD),
                    ),
                    SizedBox(height: 12),
                    Text(
                      'Henüz öğrenci eklenmedi.',
                      style: TextStyle(
                        color: navy,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      'Öğrenci ekle butonunu kullanarak '
                      'ilk öğrencinizi kaydedebilirsiniz.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.blueGrey),
                    ),
                  ],
                ),
              )
            else
              ...students.map(
                (student) => Card(
                  color: Colors.white,
                  child: ListTile(
                    leading: const CircleAvatar(
                      backgroundColor: Color(0xFFE6EFFB),
                      child: Icon(Icons.person, color: blue),
                    ),
                    title: Text(
                      student.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Text(student.grade),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => StudentProfilePage(student: student),
    ),
  );
},
                  ),
                ),
              ),
            const SizedBox(height: 22),
            const Text(
              'Eğitim yönetimi',
              style: TextStyle(
                color: navy,
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            const FeatureTile(
              icon: Icons.menu_book,
              title: 'Ders ve konu takibi',
              subtitle: 'Dersleri ve konu ilerlemelerini yönet',
            ),
            const FeatureTile(
              icon: Icons.event_note,
              title: 'Çalışma planları',
              subtitle: 'Öğrenciler için çalışma programı hazırla',
            ),
            const FeatureTile(
              icon: Icons.assignment_turned_in,
              title: 'Ödev ve görevler',
              subtitle: 'Verilen görevleri ve tamamlanma durumlarını izle',
            ),
            const FeatureTile(
              icon: Icons.bar_chart,
              title: 'Gelişim raporları',
              subtitle: 'Akademik ilerlemeyi incele',
            ),
          ],
        ),
      ),
    );
  }
}

class SummaryCard extends StatelessWidget {
  const SummaryCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
    super.key,
  });

  final String title;
  final String value;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(19),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(icon, color: color, size: 25),
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            title,
            style: const TextStyle(
              color: navy,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class FeatureTile extends StatelessWidget {
  const FeatureTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    super.key,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: const CircleAvatar(
          backgroundColor: Color(0xFFEAF1FA),
          child: Icon(Icons.arrow_forward, color: blue),
        ),
        title: Text(
          title,
          style: const TextStyle(
            color: navy,
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(subtitle),
        trailing: Icon(icon, color: blue),
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('$title sonraki aşamada açılacak.')),
          );
        },
      ),
    );
  }
}
class StudentProfilePage extends StatelessWidget {
  final Student student;

  const StudentProfilePage({
    super.key,
    required this.student,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: const Text('Öğrenci Profili'),
        backgroundColor: navy,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: navy,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              children: [
                const CircleAvatar(
                  radius: 34,
                  backgroundColor: Colors.white,
                  child: Icon(
                    Icons.person,
                    size: 38,
                    color: blue,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  student.name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  student.grade,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 15,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          _ProfileSectionCard(
            icon: Icons.menu_book,
            title: 'Ders ve konu takibi',
            description: 'Derslerdeki konu ilerlemesini takip et.',
          ),
          _ProfileSectionCard(
            icon: Icons.calendar_month,
            title: 'Çalışma planı',
            description: 'Öğrenciye özel çalışma programı oluştur.',
          ),
          _ProfileSectionCard(
            icon: Icons.edit_note,
            title: 'Günlük çalışma',
            description: 'Günlük çalışma süresini ve soru sayılarını izle.',
          ),
          _ProfileSectionCard(
            icon: Icons.assignment,
            title: 'Deneme sınavları',
            description: 'Deneme sonuçlarını ve net gelişimini kaydet.',
          ),
          _ProfileSectionCard(
            icon: Icons.trending_up,
            title: 'Gelişim durumu',
            description: 'Öğrencinin ilerlemesini ve başarı durumunu gör.',
          ),
        ],
      ),
    );
  }
}

class _ProfileSectionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const _ProfileSectionCard({
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        contentPadding: const EdgeInsets.all(14),
        leading: CircleAvatar(
          backgroundColor: const Color(0xFFE6EFFB),
          child: Icon(icon, color: blue),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 5),
          child: Text(description),
        ),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}


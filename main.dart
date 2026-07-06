main.
import 'package:flutter/material.dart';

void main() {
  runApp(const FootballApp());
}

class FootballApp extends StatelessWidget {
  const FootballApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      // إجبار التطبيق بالكامل على دعم اتجاه اللغة العربية من اليمين لليسار (RTL)
      builder: (context, child) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: child!,
        );
      },
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A), // الخلفية الداكنة الأنيقة
      appBar: AppBar(
        title: const Text(
          'تطبيق كورة لايف', 
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22)
        ),
        backgroundColor: const Color(0xFF1E293B),
        elevation: 0,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),
            // 1. شريط البطولات القابل للسحب الجانبي
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildLeagueChip('كل المباريات', isActive: true),
                  _buildLeagueChip('الدوري الإنجليزي'),
                  _buildLeagueChip('دوري أبطال أوروبا'),
                  _buildLeagueChip('الدوري الإسباني'),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'مباريات اليوم المباشرة',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white70),
            ),
            const SizedBox(height: 12),
            // 2. قائمة كروت المباريات الاحترافية
            Expanded(
              child: ListView(
                children: [
                  _buildMatchCard(
                    team1: 'ريال مدريد', logo1: '👑', score1: '2',
                    team2: 'برشلونة', logo2: '🔵', score2: '1',
                    time: '75\'', isLive: true, // مباراة مباشرة محاطة بوميض أخضر
                  ),
                  _buildMatchCard(
                    team1: 'مانشستر سيتي', logo1: '🩵', score1: '0',
                    team2: 'ليفربول', logo2: '🔴', score2: '0',
                    time: '22:00', isLive: false,
                  ),
                  _buildMatchCard(
                    team1: 'بايرن ميونخ', logo1: '🔴', score1: '3',
                    team2: 'دورتموند', logo2: '🟡', score2: '0',
                    time: 'انتهت', isLive: false,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // دالة بناء أزرار شريط البطولات
  Widget _buildLeagueChip(String title, {bool isActive = false}) {
    return Container(
      margin: const EdgeInsets.only(left: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isActive ? const Color(0xFF10B981) : const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        title,
        style: TextStyle(
          color: isActive ? Colors.black : Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  // دالة بناء كرت المباراة الاحترافي
  Widget _buildMatchCard({
    required String team1, required String logo1, required String score1,
    required String team2, required String logo2, required String score2,
    required String time, required bool isLive,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(16),
        // إضافة إطار مضيء للمباراة الحية
        border: isLive ? Border.all(color: const Color(0xFF10B981), width: 1.5) : null,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // الفريق الأول (يمين الشاشة)
          Expanded(
            child: Row(
              children: [
                Text(logo1, style: const TextStyle(fontSize: 24)),
                const SizedBox(width: 8),
                Text(team1, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
              ],
            ),
          ),
          // النتيجة وتوقيت المباراة (منتصف الشاشة)
          Column(
            children: [
              Text(
                '$score1 - $score2',
                style: TextStyle(
                  fontSize: 20, 
                  fontWeight: FontWeight.bold,
                 

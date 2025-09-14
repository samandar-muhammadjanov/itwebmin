import 'package:flutter/material.dart';
import 'package:itwebmin_app/core/constants/app_colors.dart';
import 'package:itwebmin_app/presentation/shared/widgets/service_card.dart';

class ServicesScreen extends StatelessWidget {
  const ServicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bizning xizmatlar'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Biznesingiz uchun IT yechimlar',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Biz sizning biznesingiz rivojlanishi uchun keng ko\'lamli IT xizmatlarni taklif qilamiz',
              style: TextStyle(
                fontSize: 16,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 24),
            
            // Services Grid
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 0.9,
              children: const [
                ServiceCard(
                  icon: Icons.computer,
                  title: 'Kompyuter yig\'ish',
                  description: 'Har qanday vazifalar uchun professional kompyuterlar yig\'ish',
                ),
                ServiceCard(
                  icon: Icons.language,
                  title: 'Veb-dasturlash',
                  description: 'Zamonaviy veb-saytlar va ilovalar yaratish',
                ),
                ServiceCard(
                  icon: Icons.phone_android,
                  title: 'Mobil ilovalar',
                  description: 'Kross-platformali mobil ilovalarni ishlab chiqish',
                ),
                ServiceCard(
                  icon: Icons.settings_suggest,
                  title: 'Dasturiy ta\'minotni sozlash',
                  description: 'Dasturiy ta\'minotni o\'rnatish va sozlash',
                ),
                ServiceCard(
                  icon: Icons.security,
                  title: 'Kiberxavfsizlik',
                  description: 'Ma\'lumotlarni himoya qilish va xavfsizlik',
                ),
                ServiceCard(
                  icon: Icons.support_agent,
                  title: 'IT-autsorsing',
                  description: 'IT-infratuzilmani kompleks xizmat ko\'rsatish',
                ),
                ServiceCard(
                  icon: Icons.cloud_upload,
                  title: 'Bulut yechimlari',
                  description: 'Bulut xizmatlari va xostingni joriy etish',
                ),
                ServiceCard(
                  icon: Icons.storage,
                  title: 'Server ma\'muriyati',
                  description: 'Server uskunalarini sozlash va qo\'llab-quvvatlash',
                ),
              ],
            ),
            
            const SizedBox(height: 32),
            
            // CTA Section
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  const Text(
                    'Kerakli xizmatni topolmadingizmi?',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Biz bilan bog\'laning va biz sizning ehtiyojlaringizga mos yechimni taklif qilamiz',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      // Navigate to contact form
                      Navigator.pushNamed(context, '/contact');
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 32),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      elevation: 0,
                    ),
                    child: const Text('Biz bilan bog\'lanish'),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}

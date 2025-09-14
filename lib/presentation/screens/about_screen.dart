import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:itwebmin_app/core/constants/app_colors.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  Future<void> _launchUrl(String url) async {
    try {
      final uri = Uri.parse(url);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri);
      }
    } catch (e) {
      debugPrint('Could not launch $url: $e');
    }
  }

  Widget _buildSocialButton({
    required BuildContext context,
    required IconData icon,
    required VoidCallback onPressed,
  }) {
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(30),
      child: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Icon(icon, size: 24, color: AppColors.primary),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hero Section
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [AppColors.primary, AppColors.primaryDark],
                ),
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  // Company Logo Placeholder
                  Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.business,
                      size: 50,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'ITWEBMIN',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Sizning biznesingiz uchun keng ko\'lamli IT yechimlar',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),

            // About Section
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Kompaniya haqida',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'ITWEBMIN - har qanday miqyosdagi bizneslar uchun to\'liq qamrovli IT xizmatlarni taqdim etishga ixtisoslashgan professional jamoamiz. Bizning kompaniyamiz 2020 yilda korxonalarga zamonaviy texnologiyalar yordamida yangi darajaga ko\'tarilishiga yordam berish maqsadida tashkil etilgan.',
                    style: TextStyle(
                      fontSize: 16,
                      color: AppColors.textSecondary,
                      height: 1.6,
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Features
                  _buildFeatureItem(
                    icon: Icons.rocket_launch,
                    title: 'Missiyamiz',
                    description:
                        'Biz mijozlarimizga o\'z biznes maqsadlariga erishishda va raqobatdosh ustunlikka ega bo\'lishlarida yordam beradigan innovatsion IT yechimlarni taqdim etishga intilamiz.',
                  ),
                  const SizedBox(height: 20),
                  _buildFeatureItem(
                    icon: Icons.visibility,
                    title: 'Ko\'zlagan maqsadimiz',
                    description:
                        'Mijozlarimizning muammolarini hal qilishda sifat, ishonchlilik va innovatsion yondashuv uchun tan olingan yetakchi IT xizmatlar provayderiga aylanish.',
                  ),
                  const SizedBox(height: 20),
                  _buildFeatureItem(
                    icon: Icons.star,
                    title: 'Qadriyatlarimiz',
                    description:
                        'Mijozlarga yo\'naltirilganlik, professionalizm, innovatsiyalar, ishonchlilik va shaffoflik - bu bizning ishimiz asosidir.',
                  ),

                  const SizedBox(height: 32),

                  // Team Section
                  const Text(
                    'Bizning jamoa',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Bizning jamoamiz IT sohasining turli yo\'nalishlarida tajribali mutaxassislardan iborat bo\'lib, ularni texnologiyalarga bo\'lgan muhabbat va mukammallikka intilish birlashtiradi.',
                    style: TextStyle(
                      fontSize: 16,
                      color: AppColors.textSecondary,
                      height: 1.6,
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Team Members Grid
                  GridView.count(
                    padding: EdgeInsets.zero,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 0.67,
                    children: const [
                      _TeamMemberCard(
                        name: 'Alisher Karimov',
                        role: 'Texnik direktor',
                        image: 'https://picsum.photos/200/300?random=1',
                      ),
                      _TeamMemberCard(
                        name: 'Dilfuza Yusupova',
                        role: 'Ishlab chiqish bo\'limi boshlig\'i',
                        image: 'https://picsum.photos/200/300?random=2',
                      ),
                      _TeamMemberCard(
                        name: 'Javohir Toshmatov',
                        role: 'Bosh dasturchi',
                        image: 'https://picsum.photos/200/300?random=3',
                      ),
                      _TeamMemberCard(
                        name: 'Madina Qodirova',
                        role: 'UI/UX dizayner',
                        image: 'https://picsum.photos/200/300?random=4',
                      ),
                    ],
                  ),

                  const SizedBox(height: 40),

                  // Contact Section
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.grey[50],
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Biz bilan bog\'lanish',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 20),

                        // Contact Info
                        _buildContactInfo(
                          icon: Icons.email,
                          title: 'Elektron pochta',
                          value: 'itwebmin@gmail.com',
                          onTap: () => _launchUrl('mailto:itwebmin@gmail.com'),
                        ),
                        const SizedBox(height: 16),
                        _buildContactInfo(
                          icon: Icons.phone,
                          title: 'Telefon',
                          value: '+998 90 788-74-92',
                          onTap: () => _launchUrl('tel:+998907887492'),
                        ),
                        const SizedBox(height: 16),
                        _buildContactInfo(
                          icon: Icons.location_on,
                          title: 'Manzil',
                          value: 'Toshkent sh. Sergeli t., 8a-mavze, 3-uy',
                          onTap: () => _launchUrl('https://maps.google.com/'),
                        ),
                        const SizedBox(height: 16),
                        _buildContactInfo(
                          icon: Icons.access_time,
                          title: 'Ish vaqti',
                          value:
                              'Dushanba-Shanba: 9:00 - 18:00\nYakshanba: Dam olish kuni',
                        ),

                        const SizedBox(height: 24),

                        // Social Media
                        const Text(
                          'Ijtimoiy tarmoqlarda bizni kuzatib boring',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            _buildSocialButton(
                              context: context,
                              icon: Icons.telegram,
                              onPressed: () =>
                                  _launchUrl('https://t.me/itwebmin'),
                            ),
                            const SizedBox(width: 12),
                            _buildSocialButton(
                              context: context,
                              icon: Icons.phone,
                              onPressed: () => _launchUrl('tel:+998907887492'),
                            ),
                            const SizedBox(width: 12),
                            _buildSocialButton(
                              context: context,
                              icon: Icons.email,
                              onPressed: () =>
                                  _launchUrl('mailto:itwebmin@gmail.com'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 40),

                  // Map Section
                  const Text(
                    'Как нас найти',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    height: 200,
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey[300]!),
                    ),
                    child: const Center(
                      child: Icon(Icons.map, size: 50, color: Colors.grey),
                    ),
                  ),

                  const SizedBox(height: 60),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeatureItem({
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, size: 24, color: AppColors.primary),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                description,
                style: const TextStyle(
                  fontSize: 14,
                  color: AppColors.textSecondary,
                  height: 1.5,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildContactInfo({
    required IconData icon,
    required String title,
    required String value,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 20, color: AppColors.primary),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 14,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    value,
                    style: TextStyle(
                      fontSize: 15,
                      color: onTap != null
                          ? AppColors.primary
                          : AppColors.textPrimary,
                      fontWeight: FontWeight.w500,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TeamMemberCard extends StatelessWidget {
  final String name;
  final String role;
  final String image;

  const _TeamMemberCard({
    required this.name,
    required this.role,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: AppColors.primary),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Member Photo
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
            child: AspectRatio(
              aspectRatio: 1,
              child: Container(
                color: Colors.grey[200],
                child: const Icon(Icons.person, size: 50, color: Colors.grey),
              ),
            ),
          ),

          // Member Info
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  role,
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppColors.primary,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

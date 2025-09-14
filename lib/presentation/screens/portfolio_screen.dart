import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:itwebmin_app/core/constants/app_colors.dart';

class PortfolioScreen extends StatelessWidget {
  const PortfolioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Sample portfolio items (in a real app, this would come from an API or database)
    final List<Map<String, dynamic>> portfolioItems = [
      {
        'title': 'Korporativ veb-sayt',
        'category': 'Veb-dasturlash',
        'image': 'https://picsum.photos/800/600?random=101',
        'description': 'Zamonaviy korporativ veb-sayt yaratish tizimi',
      },
      {
        'title': 'Mobil ilova',
        'category': 'Mobil dasturlash',
        'image': 'https://picsum.photos/800/600?random=102',
        'description': 'iOS va Android uchun kross-platformali ilova',
      },
      {
        'title': 'Internet-do\'kon',
        'category': 'Veb-dasturlash',
        'image': 'https://picsum.photos/800/600?random=103',
        'description': 'To\'liq funksional internet-do\'kon',
      },
      {
        'title': 'Korporativ portal',
        'category': 'Veb-dasturlash',
        'image': 'https://picsum.photos/800/600?random=104',
        'description':
            'Hujjatlar va vazifalarni boshqarish tizimiga ega korporativ portal',
      },
      {
        'title': 'Ochilish sahifasi',
        'category': 'Veb-dasturlash',
        'image': 'https://picsum.photos/800/600?random=105',
        'description':
            'Yuqori konversiyali reklama kampaniyasi uchun bitta sahifali veb-sayt',
      },
      {
        'title': 'Veb-ilova',
        'category': 'Veb-dasturlash',
        'image': 'https://picsum.photos/800/600?random=106',
        'description': 'Oflayn rejimda ishlaydigan progressiv veb-ilova',
      },
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Portfolio')),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // SizedBox(
            //   height: 250,
            //   child: Stack(
            //     children: [
            //       PageView.builder(
            //         itemCount: portfolioItems.take(3).length,
            //         controller: PageController(viewportFraction: 0.9),
            //         itemBuilder: (context, index) {
            //           final item = portfolioItems[index];
            //           return GestureDetector(
            //             onTap: () => _showPortfolioDetails(context, item),
            //             child: Container(
            //               margin: const EdgeInsets.symmetric(horizontal: 5.0),
            //               decoration: BoxDecoration(
            //                 borderRadius: BorderRadius.circular(12),
            //                 boxShadow: [
            //                   BoxShadow(
            //                     color: Colors.black.withOpacity(0.1),
            //                     blurRadius: 10,
            //                     offset: const Offset(0, 4),
            //                   ),
            //                 ],
            //                 image: const DecorationImage(
            //                   image: AssetImage('assets/images/portfolio/placeholder.jpg'),
            //                   fit: BoxFit.cover,
            //                 ),
            //               ),
            //               child: Container(
            //                 decoration: BoxDecoration(
            //                   borderRadius: BorderRadius.circular(12),
            //                   gradient: LinearGradient(
            //                     begin: Alignment.bottomCenter,
            //                     end: Alignment.topCenter,
            //                     colors: [
            //                       Colors.black.withOpacity(0.7),
            //                       Colors.transparent,
            //                     ],
            //                   ),
            //                 ),
            //                 padding: const EdgeInsets.all(16.0),
            //                 child: Column(
            //                   mainAxisAlignment: MainAxisAlignment.end,
            //                   crossAxisAlignment: CrossAxisAlignment.start,
            //                   children: [
            //                     Container(
            //                       padding: const EdgeInsets.symmetric(
            //                         horizontal: 8,
            //                         vertical: 4,
            //                       ),
            //                       decoration: BoxDecoration(
            //                         color: Theme.of(context).primaryColor,
            //                         borderRadius: BorderRadius.circular(4),
            //                       ),
            //                       child: Text(
            //                         item['category'],
            //                         style: const TextStyle(
            //                           color: Colors.white,
            //                           fontSize: 12,
            //                           fontWeight: FontWeight.w500,
            //                         ),
            //                       ),
            //                     ),
            //                     const SizedBox(height: 8),
            //                     Text(
            //                       item['title'],
            //                       style: const TextStyle(
            //                         color: Colors.white,
            //                         fontSize: 20,
            //                         fontWeight: FontWeight.bold,
            //                       ),
            //                     ),
            //                   ],
            //                 ),
            //               ),
            //             ),
            //           );
            //         },
            //       ),
            //       Positioned(
            //         left: 0,
            //         right: 0,
            //         bottom: 10,
            //         child: Center(
            //           child: SmoothPageIndicator(
            //             controller: PageController(viewportFraction: 0.9),
            //             count: 3,
            //             effect: WormEffect(
            //               dotHeight: 8,
            //               dotWidth: 8,
            //               spacing: 5,
            //               activeDotColor: Theme.of(context).primaryColor,
            //               dotColor: Colors.grey[300]!,
            //             ),
            //           ),
            //         ),
            //       ),
            //     ],
            //   ),
            // ),
            const SizedBox(height: 24),

            // Portfolio Grid
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Bizning loyihalarimiz',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Bizning so\'nggi ishlarimiz va loyihalarimiz bilan tanishib chiqing',
                    style: TextStyle(
                      fontSize: 16,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Portfolio Grid
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                          childAspectRatio: 0.69,
                        ),
                    itemCount: portfolioItems.length,
                    itemBuilder: (context, index) {
                      return _buildPortfolioItem(
                        context,
                        portfolioItems[index],
                      );
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),

            // CTA Section
            Container(
              width: double.infinity,
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withOpacity(0.3),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                children: [
                  const Text(
                    'Хотите такой же проект?',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Оставьте заявку, и мы обсудим детали вашего проекта',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white70, fontSize: 15),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      // Navigate to contact form
                      Navigator.pushNamed(context, '/contact');
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: AppColors.primary,
                      padding: const EdgeInsets.symmetric(
                        vertical: 12,
                        horizontal: 32,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      elevation: 0,
                    ),
                    child: const Text('Обсудить проект'),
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

  Widget _buildPortfolioItem(BuildContext context, Map<String, dynamic> item) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          _showPortfolioDetails(context, item);
        },
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            minHeight: 0,
            maxHeight: double.infinity,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              // Image
              AspectRatio(
                aspectRatio: 1,
                child: Container(
                  color: Colors.grey[200],
                  child: const Icon(Icons.image, size: 40, color: Colors.grey),
                ),
              ),

              // Content
              Padding(
                padding: const EdgeInsets.all(10.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      item['category'],
                      style: const TextStyle(
                        fontSize: 10,
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item['title'],
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item['description'],
                      style: const TextStyle(
                        fontSize: 11,
                        color: AppColors.textSecondary,
                        height: 1.2,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFeatureItem(BuildContext context, String text, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(icon, color: Theme.of(context).primaryColor, size: 20),
          const SizedBox(width: 12),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 16))),
        ],
      ),
    );
  }

  void _showPortfolioDetails(BuildContext context, Map<String, dynamic> item) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.8,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Image with close button
            Stack(
              children: [
                // Image
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(20),
                  ),
                  child: Image.network(
                    item['image'],
                    height: 200,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                // Close button
                Positioned(
                  top: 16,
                  right: 16,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Colors.black54,
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.close, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                ),
              ],
            ),
            // Content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Category
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Theme.of(context).primaryColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        item['category'],
                        style: TextStyle(
                          color: Theme.of(context).primaryColor,
                          fontWeight: FontWeight.w500,
                          fontSize: 12,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    // Title
                    Text(
                      item['title'],
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Description
                    Text(
                      item['description'],
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey[700],
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 24),
                    // Features
                    const Text(
                      'Основные особенности:',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildFeatureItem(
                      context,
                      'Адаптивный дизайн',
                      Icons.phone_android,
                    ),
                    _buildFeatureItem(context, 'Быстрая загрузка', Icons.speed),
                    _buildFeatureItem(context, 'Безопасность', Icons.security),
                    _buildFeatureItem(context, 'SEO-оптимизация', Icons.search),
                    const SizedBox(height: 24),
                    // CTA Button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          // Navigate to contact screen
                          Navigator.pop(context);
                          // You can add navigation to contact screen here
                        },
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: const Text(
                          'O\'xshash loyihani buyurtma berish',
                          style: TextStyle(fontSize: 16),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, size: 20, color: AppColors.textSecondary),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 12,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

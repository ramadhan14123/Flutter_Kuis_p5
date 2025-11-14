import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/tugas_4/category.dart';
import '../../models/tugas_4/user_activity.dart';
import '../../providers/dark_mode_provider.dart';
import '../../utils/responsive_helper.dart';
import '../../widgets/modern_app_bar.dart';
import '../../widgets/tugas_4/category_card.dart';
import '../../widgets/tugas_4/summary_section.dart';
import '../../widgets/tugas_4/activity_tile.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveHelper.isMobile(context);

    // Sample data - 8 categories (2 rows x 4 columns) - E-commerce style
    final List<Category> categories = [
      Category(
        id: 1,
        name: 'Elektronik',
        icon: 'shopping',
        color: 'blue',
      ),
      Category(
        id: 2,
        name: 'Pakaian',
        icon: 'shopping',
        color: 'pink',
      ),
      Category(
        id: 3,
        name: 'Makanan',
        icon: 'shopping',
        color: 'orange',
      ),
      Category(
        id: 4,
        name: 'Kecantikan',
        icon: 'shopping',
        color: 'red',
      ),
      Category(
        id: 5,
        name: 'Olahraga',
        icon: 'shopping',
        color: 'green',
      ),
      Category(
        id: 6,
        name: 'Rumah & Dapur',
        icon: 'shopping',
        color: 'amber',
      ),
      Category(
        id: 7,
        name: 'Buku & Media',
        icon: 'shopping',
        color: 'purple',
      ),
      Category(
        id: 8,
        name: 'Lainnya',
        icon: 'shopping',
        color: 'teal',
      ),
    ];

    final List<UserActivity> activities = [
      UserActivity(
        id: 1,
        title: 'Upload File',
        description: 'Dokumen.pdf berhasil diunggah',
        icon: 'upload',
        timestamp: DateTime.now().subtract(const Duration(minutes: 5)),
        status: 'Completed',
      ),
      UserActivity(
        id: 2,
        title: 'Pembayaran Diterima',
        description: 'Pembayaran Rp 500.000 dari Toko ABC',
        icon: 'payment',
        timestamp: DateTime.now().subtract(const Duration(hours: 2)),
        status: 'Completed',
      ),
      UserActivity(
        id: 3,
        title: 'Download Laporan',
        description: 'Laporan_Q4_2024.xlsx sedang diunduh',
        icon: 'download',
        timestamp: DateTime.now().subtract(const Duration(hours: 3)),
        status: 'Pending',
      ),
      UserActivity(
        id: 4,
        title: 'Pesan Baru',
        description: 'Anda memiliki 3 pesan baru',
        icon: 'message',
        timestamp: DateTime.now().subtract(const Duration(days: 1)),
        status: 'Completed',
      ),
    ];

    return Scaffold(
      appBar: ModernAppBar(title: 'Dashboard'),
      body: Consumer<DarkModeProvider>(
        builder: (context, darkModeProvider, _) {
          final isDarkMode = darkModeProvider.isDarkMode;
          final bgColor = isDarkMode ? Colors.grey[950] : Colors.grey[50];
          final sectionTitleColor = isDarkMode ? Colors.white : Colors.black87;

          return Container(
            color: bgColor,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  // 1. KATEGORI POPULER (Compact - Top Section)
                  Padding(
                    padding: EdgeInsets.all(isMobile ? 12.0 : 16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Kategori Populer',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: sectionTitleColor,
                          ),
                        ),
                        const SizedBox(height: 12),
                        GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 4,
                            mainAxisSpacing: 8,
                            crossAxisSpacing: 8,
                            childAspectRatio: 0.85,
                          ),
                          itemCount: categories.length,
                          itemBuilder: (context, index) {
                            return CategoryCard(category: categories[index]);
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  
                  // 2. RINGKASAN HARI INI (Middle Section - Horizontal Scroll)
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: isMobile ? 12.0 : 16.0,
                    ),
                    child: SummarySection(
                      items: [
                        SummaryItem(
                          label: 'TRANSAKSI',
                          value: '12',
                          subtitle: 'Hari ini',
                          icon: Icons.trending_up_rounded,
                          color: Colors.green,
                        ),
                        SummaryItem(
                          label: 'PENGGUNA',
                          value: '2.4K',
                          subtitle: 'Online sekarang',
                          icon: Icons.people_rounded,
                          color: Colors.blue,
                        ),
                        SummaryItem(
                          label: 'RATING',
                          value: '4.8',
                          subtitle: 'Dari 5 bintang',
                          icon: Icons.star_rounded,
                          color: Colors.amber,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  
                  // 3. AKTIVITAS TERAKHIR (Bottom Section)
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: isMobile ? 12.0 : 16.0,
                    ),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Aktivitas Terakhir',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: sectionTitleColor,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: activities.length,
                    itemBuilder: (context, index) {
                      return ActivityTile(
                        activity: activities[index],
                      );
                    },
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

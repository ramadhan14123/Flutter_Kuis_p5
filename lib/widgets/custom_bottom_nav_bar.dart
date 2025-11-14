import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/dark_mode_provider.dart';

class CustomBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const CustomBottomNavBar({
    Key? key,
    required this.currentIndex,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<DarkModeProvider>(
      builder: (context, darkModeProvider, _) {
        final isDarkMode = darkModeProvider.isDarkMode;
        
        return BottomNavigationBar(
          currentIndex: currentIndex,
          selectedItemColor: isDarkMode ? Colors.blue.shade300 : Colors.blue,
          unselectedItemColor: isDarkMode ? Colors.grey[500] : Colors.grey,
          type: BottomNavigationBarType.fixed,
          elevation: 8,
          backgroundColor: isDarkMode ? Colors.grey[900] : Colors.white,
          onTap: onTap,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.shopping_bag_rounded),
              label: 'Produk',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_rounded),
              label: 'Mahasiswa',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.phone_rounded),
              label: 'Kontak',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.dashboard_rounded),
              label: 'Dashboard',
            ),
          ],
        );
      },
    );
  }
}

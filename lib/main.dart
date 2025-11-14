import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'screens/tugas_1/product_grid_screen.dart';
import 'screens/tugas_2/student_profile_screen.dart';
import 'screens/tugas_3/contact_list_screen.dart';
import 'screens/tugas_4/dashboard_screen.dart';
import 'widgets/custom_bottom_nav_bar.dart';
import 'providers/dark_mode_provider.dart';
import 'utils/app_theme.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => DarkModeProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<DarkModeProvider>(
      builder: (context, darkModeProvider, child) {
        return MaterialApp(
          title: 'Kuis Pertemuan 5',
          theme: AppThemeData.getLightTheme(),
          darkTheme: AppThemeData.getDarkTheme(),
          themeMode: darkModeProvider.isDarkMode ? ThemeMode.dark : ThemeMode.light,
          home: const HomePage(),
          debugShowCheckedModeBanner: false,
        );
      },
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const ProductGridScreen(),
    const StudentProfileScreen(),
    const ContactListScreen(),
    const DashboardScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }
}

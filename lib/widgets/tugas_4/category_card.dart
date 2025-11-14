import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/tugas_4/category.dart';
import '../../providers/dark_mode_provider.dart';

class CategoryCard extends StatelessWidget {
  final Category category;

  const CategoryCard({
    Key? key,
    required this.category,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<DarkModeProvider>(
      builder: (context, darkModeProvider, _) {
        final isDarkMode = darkModeProvider.isDarkMode;
        final cardColor = isDarkMode ? Colors.grey[900] : Colors.white;
        final textColor = isDarkMode ? Colors.white : Colors.black87;
        final shadowColor = isDarkMode ? Colors.black.withOpacity(0.15) : Colors.grey.withOpacity(0.1);

        return Container(
          decoration: BoxDecoration(
            color: cardColor,
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                color: shadowColor,
                blurRadius: 6,
                offset: const Offset(0, 1),
              ),
            ],
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('${category.name} dipilih'),
                    duration: const Duration(milliseconds: 800),
                    backgroundColor: isDarkMode ? Colors.grey[800] : Colors.grey[700],
                  ),
                );
              },
              borderRadius: BorderRadius.circular(10),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: _getColorFromString(category.color).withOpacity(0.15),
                      ),
                      child: Center(
                        child: Icon(
                          _getIconDataByCategory(category.name),
                          color: _getColorFromString(category.color),
                          size: 16,
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      category.name,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 8,
                        fontWeight: FontWeight.w600,
                        color: textColor,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  IconData _getIconDataByCategory(String categoryName) {
    switch (categoryName.toLowerCase()) {
      case 'elektronik':
        return Icons.devices_rounded;
      case 'pakaian':
        return Icons.checkroom_rounded;
      case 'makanan':
        return Icons.restaurant_menu_rounded;
      case 'kecantikan':
        return Icons.palette_rounded;
      case 'olahraga':
        return Icons.sports_soccer_rounded;
      case 'rumah & dapur':
        return Icons.home_rounded;
      case 'buku & media':
        return Icons.library_books_rounded;
      case 'lainnya':
        return Icons.category_rounded;
      default:
        return Icons.shopping_cart_rounded;
    }
  }

  Color _getColorFromString(String colorName) {
    switch (colorName.toLowerCase()) {
      case 'blue':
        return Colors.blue;
      case 'red':
        return Colors.red;
      case 'green':
        return Colors.green;
      case 'orange':
        return Colors.orange;
      case 'purple':
        return Colors.purple;
      case 'pink':
        return Colors.pink;
      case 'teal':
        return Colors.teal;
      case 'amber':
        return Colors.amber;
      default:
        return Colors.blue;
    }
  }
}

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/tugas_2/student.dart';
import '../../providers/dark_mode_provider.dart';

class StudentDetailDialog extends StatelessWidget {
  final Student student;

  const StudentDetailDialog({
    Key? key,
    required this.student,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<DarkModeProvider>(
      builder: (context, darkModeProvider, _) {
        final isDarkMode = darkModeProvider.isDarkMode;
        final bgColor = isDarkMode ? Colors.grey[900] : Colors.white;
        final textColor = isDarkMode ? Colors.white : Colors.black87;
        final avatarBgColor = isDarkMode ? Colors.grey[800] : Colors.grey[200];
        final closeIconColor = isDarkMode ? Colors.grey[400] : Colors.grey[600];
        final containerBgColor = isDarkMode ? Colors.grey[850] : Colors.grey[50];
        final containerBorderColor = isDarkMode 
            ? Colors.grey[700] 
            : Colors.grey[200];

        return Dialog(
          backgroundColor: bgColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Close Button
                  Align(
                    alignment: Alignment.topRight,
                    child: GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Icon(
                        Icons.close_rounded,
                        color: closeIconColor,
                        size: 24,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Profile Image
                  CircleAvatar(
                    radius: 60,
                    backgroundColor: avatarBgColor,
                    backgroundImage: AssetImage(student.photoPath),
                  ),
                  const SizedBox(height: 20),

                  // Name
                  Text(
                    student.name,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: textColor,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),

                  // NIM
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.blue.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      'NIM: ${student.nim}',
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: Colors.blue,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Detail Items
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: containerBgColor,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: containerBorderColor!),
                    ),
                    child: Column(
                      children: [
                        _DetailRow(
                          label: 'Program Studi',
                          value: student.program,
                          icon: Icons.school_rounded,
                          isDarkMode: isDarkMode,
                        ),
                        const SizedBox(height: 12),
                        _DetailRow(
                          label: 'Email',
                          value: student.email,
                          icon: Icons.email_rounded,
                          isDarkMode: isDarkMode,
                        ),
                        const SizedBox(height: 12),
                        _DetailRow(
                          label: 'No. Telepon',
                          value: student.phone,
                          icon: Icons.phone_rounded,
                          isDarkMode: isDarkMode,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Close Button
                  SizedBox(
                    width: double.infinity,
                    child: Material(
                      color: Colors.blue,
                      borderRadius: BorderRadius.circular(12),
                      child: InkWell(
                        onTap: () => Navigator.pop(context),
                        borderRadius: BorderRadius.circular(12),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          child: Text(
                            'Tutup',
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final bool isDarkMode;

  const _DetailRow({
    Key? key,
    required this.label,
    required this.value,
    required this.icon,
    required this.isDarkMode,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final labelColor = isDarkMode ? Colors.grey[400] : Colors.grey[600];
    final valueColor = isDarkMode ? Colors.white : Colors.black87;

    return Row(
      children: [
        Icon(icon, color: Colors.blue, size: 20),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  color: labelColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: valueColor,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

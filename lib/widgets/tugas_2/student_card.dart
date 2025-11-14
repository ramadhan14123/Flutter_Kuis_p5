import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/tugas_2/student.dart';
import 'student_detail_dialog.dart';
import '../../utils/responsive_helper.dart';
import '../../providers/dark_mode_provider.dart';

class StudentCard extends StatefulWidget {
  final Student student;

  const StudentCard({
    Key? key,
    required this.student,
  }) : super(key: key);

  @override
  State<StudentCard> createState() => _StudentCardState();
}

class _StudentCardState extends State<StudentCard> {
  bool _isPressed = false;

  void _showDetailDialog() {
    showDialog(
      context: context,
      builder: (context) => StudentDetailDialog(student: widget.student),
    );
  }

  @override
  Widget build(BuildContext context) {
    final padding = ResponsiveHelper.getPadding(context);
    final borderRadius = ResponsiveHelper.getBorderRadius(context);
    final isMobile = ResponsiveHelper.isMobile(context);
    final avatarRadius = isMobile ? 50.0 : 55.0;

    return Consumer<DarkModeProvider>(
      builder: (context, darkModeProvider, _) {
        final isDarkMode = darkModeProvider.isDarkMode;
        final cardColor = isDarkMode ? Colors.grey[900] : Colors.white;
        final textColor = isDarkMode ? Colors.white : Colors.black87;
        final subtextColor = isDarkMode ? Colors.grey[400] : Colors.grey[600];
        final shadowColor = isDarkMode 
            ? Colors.black.withOpacity(0.2) 
            : Colors.grey.withOpacity(0.2);
        final badgeBackgroundColor = isDarkMode
            ? Colors.blue.withOpacity(0.15)
            : Colors.blue.withOpacity(0.1);
        final badgeBorderColor = isDarkMode
            ? Colors.blue.withOpacity(0.25)
            : Colors.blue.withOpacity(0.2);

        return GestureDetector(
          onTapDown: (_) {
            if (mounted) setState(() => _isPressed = true);
          },
          onTapUp: (_) {
            if (mounted) setState(() => _isPressed = false);
          },
          onTapCancel: () {
            if (mounted) setState(() => _isPressed = false);
          },
          onTap: _showDetailDialog,
          child: AnimatedScale(
            scale: _isPressed ? 0.95 : 1.0,
            duration: const Duration(milliseconds: 150),
            child: Card(
              color: cardColor,
              elevation: _isPressed ? 2 : 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(borderRadius),
              ),
              shadowColor: shadowColor,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(borderRadius),
                  gradient: isDarkMode
                      ? LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            Colors.grey[900]!,
                            Colors.grey[850]!,
                          ],
                        )
                      : LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            Colors.white,
                            Colors.blue.withOpacity(0.03),
                          ],
                        ),
                ),
                child: InkWell(
                  onTap: _showDetailDialog,
                  borderRadius: BorderRadius.circular(borderRadius),
                  splashColor: Colors.blue.withOpacity(0.1),
                  highlightColor: Colors.blue.withOpacity(0.08),
                  child: Padding(
                    padding: EdgeInsets.all(padding * 0.8),
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        SizedBox(height: padding * 0.5),
                        // Profile Image
                        Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.blue.withOpacity(0.15),
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: CircleAvatar(
                            radius: avatarRadius,
                            backgroundColor: isDarkMode 
                                ? Colors.grey[800] 
                                : Colors.grey[200],
                            backgroundImage: AssetImage(widget.student.photoPath),
                            child: CircleAvatar(
                              radius: avatarRadius - 2,
                              backgroundColor: Colors.transparent,
                              child: Container(),
                            ),
                          ),
                        ),
                        SizedBox(height: padding * 0.4),

                        // Name
                        Text(
                          widget.student.name,
                          maxLines: 1,
                          textAlign: TextAlign.center,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: isMobile ? 13 : 14,
                            fontWeight: FontWeight.bold,
                            color: textColor,
                          ),
                        ),
                        SizedBox(height: padding * 0.25),

                        // NIM
                        Text(
                          'NIM: ${widget.student.nim}',
                          style: TextStyle(
                            fontSize: isMobile ? 10 : 11,
                            color: subtextColor,
                            fontWeight: FontWeight.w500,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        SizedBox(height: padding * 0.25),

                        // Program Studi
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: padding * 0.5,
                            vertical: padding * 0.25,
                          ),
                          decoration: BoxDecoration(
                            color: badgeBackgroundColor,
                            borderRadius: BorderRadius.circular(borderRadius * 0.5),
                            border: Border.all(
                              color: badgeBorderColor,
                              width: 1,
                            ),
                          ),
                          child: Text(
                            widget.student.program,
                            textAlign: TextAlign.center,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: isMobile ? 9 : 10,
                              color: Colors.blue.shade700,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),

                        // Spacer - Push button to bottom
                        const Spacer(),

                        // Button Lihat Detail
                        SizedBox(
                          width: double.infinity,
                          child: Material(
                            color: Colors.blue,
                            borderRadius: BorderRadius.circular(borderRadius * 0.5),
                            child: InkWell(
                              onTap: _showDetailDialog,
                              borderRadius: BorderRadius.circular(borderRadius * 0.5),
                              child: Padding(
                                padding: EdgeInsets.symmetric(
                                  vertical: padding * 0.35,
                                  horizontal: padding * 0.3,
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Flexible(
                                      child: Text(
                                        'Lihat Detail',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.w600,
                                          fontSize: isMobile ? 10 : 11,
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    SizedBox(width: padding * 0.15),
                                    Icon(
                                      Icons.arrow_forward_rounded,
                                      color: Colors.white,
                                      size: isMobile ? 12 : 13,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: padding * 0.5),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
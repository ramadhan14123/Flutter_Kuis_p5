import 'package:flutter/material.dart';
import '../../models/tugas_3/contact.dart';
import '../../utils/responsive_helper.dart';

class ContactCard extends StatefulWidget {
  final Contact contact;
  final VoidCallback onCallPressed;
  final bool isDarkMode;

  const ContactCard({
    Key? key,
    required this.contact,
    required this.onCallPressed,
    this.isDarkMode = false,
  }) : super(key: key);

  @override
  State<ContactCard> createState() => _ContactCardState();
}

class _ContactCardState extends State<ContactCard> {
  bool _isPressed = false;

  Color _getStatusColor() {
    switch (widget.contact.status) {
      case ContactStatus.online:
        return Colors.green;
      case ContactStatus.offline:
        return Colors.grey;
      case ContactStatus.away:
        return Colors.orange;
    }
  }

  Color _getAvatarBackgroundColor() {
    final colors = [
      Colors.blue,
      Colors.purple,
      Colors.teal,
      Colors.red,
      Colors.pink,
      Colors.indigo,
    ];
    return colors[widget.contact.name.hashCode % colors.length];
  }

  @override
  Widget build(BuildContext context) {
    final padding = ResponsiveHelper.getPadding(context);
    final borderRadius = ResponsiveHelper.getBorderRadius(context);
    final isMobile = ResponsiveHelper.isMobile(context);

    final cardColor = widget.isDarkMode 
        ? Colors.grey[900] 
        : Colors.white;
    final textColor = widget.isDarkMode 
        ? Colors.white 
        : Colors.black87;
    final subtextColor = widget.isDarkMode 
        ? Colors.grey[400] 
        : Colors.grey[600];

    return GestureDetector(
      onTapDown: (_) {
        if (mounted) {
          setState(() => _isPressed = true);
        }
      },
      onTapUp: (_) {
        if (mounted) {
          setState(() => _isPressed = false);
        }
      },
      onTapCancel: () {
        if (mounted) {
          setState(() => _isPressed = false);
        }
      },
      child: AnimatedScale(
        scale: _isPressed ? 0.98 : 1.0,
        duration: const Duration(milliseconds: 150),
        child: Card(
          color: cardColor,
          elevation: _isPressed ? 2 : 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius),
          ),
          shadowColor: Colors.grey.withOpacity(0.2),
          margin: EdgeInsets.symmetric(
            horizontal: padding * 0.5,
            vertical: padding * 0.3,
          ),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(borderRadius),
              gradient: widget.isDarkMode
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
                        Colors.blue.withOpacity(0.02),
                      ],
                    ),
            ),
            child: ListTile(
              contentPadding: EdgeInsets.symmetric(
                horizontal: padding * 0.6,
                vertical: padding * 0.3,
              ),
              // Avatar dengan status indicator
              leading: Stack(
                children: [
                  // Avatar Background
                  Container(
                    width: isMobile ? 50 : 56,
                    height: isMobile ? 50 : 56,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: _getAvatarBackgroundColor(),
                      boxShadow: [
                        BoxShadow(
                          color: _getAvatarBackgroundColor().withOpacity(0.3),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Center(
                      child: Text(
                        widget.contact.avatarLetter,
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: isMobile ? 18 : 20,
                        ),
                      ),
                    ),
                  ),
                  // Status Indicator
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      width: 16,
                      height: 16,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: _getStatusColor(),
                        border: Border.all(
                          color: cardColor ?? Colors.white,
                          width: 2,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: _getStatusColor().withOpacity(0.5),
                            blurRadius: 4,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              // Title dan Subtitle
              title: Text(
                widget.contact.name,
                style: TextStyle(
                  color: textColor,
                  fontWeight: FontWeight.bold,
                  fontSize: isMobile ? 13 : 14,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: padding * 0.15),
                  // Phone Number
                  Text(
                    widget.contact.phoneNumber,
                    style: TextStyle(
                      color: subtextColor,
                      fontSize: isMobile ? 11 : 12,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: padding * 0.15),
                  // Status Badge
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: padding * 0.4,
                      vertical: padding * 0.15,
                    ),
                    decoration: BoxDecoration(
                      color: _getStatusColor().withOpacity(0.15),
                      borderRadius: BorderRadius.circular(borderRadius * 0.3),
                      border: Border.all(
                        color: _getStatusColor().withOpacity(0.3),
                        width: 1,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 6,
                          height: 6,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: _getStatusColor(),
                          ),
                        ),
                        SizedBox(width: padding * 0.2),
                        Text(
                          widget.contact.status.displayName,
                          style: TextStyle(
                            color: _getStatusColor(),
                            fontSize: isMobile ? 10 : 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              // Call Button
              trailing: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: widget.onCallPressed,
                  borderRadius: BorderRadius.circular(50),
                  splashColor: Colors.blue.withOpacity(0.3),
                  child: Container(
                    width: isMobile ? 40 : 44,
                    height: isMobile ? 40 : 44,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.blue.withOpacity(0.1),
                      border: Border.all(
                        color: Colors.blue.withOpacity(0.3),
                        width: 1.5,
                      ),
                    ),
                    child: Icon(
                      Icons.call,
                      color: Colors.blue,
                      size: isMobile ? 18 : 20,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

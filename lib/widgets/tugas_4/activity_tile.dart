import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/tugas_4/user_activity.dart';
import '../../providers/dark_mode_provider.dart';

class ActivityTile extends StatelessWidget {
  final UserActivity activity;

  const ActivityTile({
    Key? key,
    required this.activity,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<DarkModeProvider>(
      builder: (context, darkModeProvider, _) {
        final isDarkMode = darkModeProvider.isDarkMode;
        final textColor = isDarkMode ? Colors.white : Colors.black87;
        final subtextColor = isDarkMode ? Colors.grey[400] : Colors.grey[600];
        final dividerColor = isDarkMode ? Colors.grey[800] : Colors.grey[200];
        final iconBgColor = isDarkMode ? Colors.grey[800] : Colors.grey[100];

        return Column(
          children: [
            ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 8,
              ),
              leading: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: iconBgColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Icon(
                    _getIconData(activity.icon),
                    color: _getStatusColor(activity.status),
                    size: 24,
                  ),
                ),
              ),
              title: Text(
                activity.title,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: textColor,
                  fontSize: 14,
                ),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 4),
                  Text(
                    activity.description,
                    style: TextStyle(
                      color: subtextColor,
                      fontSize: 12,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    activity.timeAgo,
                    style: TextStyle(
                      color: subtextColor,
                      fontSize: 11,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ),
              trailing: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: _getStatusColor(activity.status).withOpacity(0.15),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  activity.status,
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: _getStatusColor(activity.status),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 72, right: 16),
              child: Divider(
                color: dividerColor,
                height: 1,
                thickness: 1,
              ),
            ),
          ],
        );
      },
    );
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'completed':
        return Colors.green;
      case 'pending':
        return Colors.orange;
      case 'failed':
        return Colors.red;
      default:
        return Colors.blue;
    }
  }

  IconData _getIconData(String iconName) {
    switch (iconName.toLowerCase()) {
      case 'upload':
        return Icons.cloud_upload_rounded;
      case 'download':
        return Icons.cloud_download_rounded;
      case 'payment':
        return Icons.payment_rounded;
      case 'notification':
        return Icons.notifications_rounded;
      case 'message':
        return Icons.message_rounded;
      case 'edit':
        return Icons.edit_rounded;
      case 'delete':
        return Icons.delete_rounded;
      case 'share':
        return Icons.share_rounded;
      default:
        return Icons.history_rounded;
    }
  }
}

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../models/complaint.dart';
import '../../../core/theme.dart';
import '../../../core/constants.dart';

class ComplaintCard extends StatelessWidget {
  final Complaint complaint;
  final VoidCallback onTap;

  const ComplaintCard({
    super.key,
    required this.complaint,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.08),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header Row
                Row(
                  children: [
                    // Status Badge
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: _getStatusColor(
                          complaint.currentStatus,
                        ).withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        complaint.currentStatus,
                        style: AppTextStyles.bodySmall.copyWith(
                          color: _getStatusColor(complaint.currentStatus),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),

                    const Spacer(),

                    // Priority Indicator
                    if (complaint.urgencyLevel != null)
                      _buildPriorityIndicator(complaint.urgencyLevel!),

                    const SizedBox(width: 8),

                    // Time
                    Text(
                      _formatDate(complaint.createdAt),
                      style: AppTextStyles.bodySmall.copyWith(
                        color: AppTheme.textLight,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                // Title
                Text(
                  complaint.title,
                  style: AppTextStyles.bodyLarge.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),

                const SizedBox(height: 8),

                // Description
                Text(
                  complaint.description,
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppTheme.textSecondary,
                  ),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),

                const SizedBox(height: 12),

                // Footer Row
                Row(
                  children: [
                    // Category
                    if (complaint.category != null)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppTheme.primaryColor.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              _getCategoryIcon(complaint.category!.name),
                              size: 16,
                              color: AppTheme.primaryColor,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              complaint.category!.name,
                              style: AppTextStyles.bodySmall.copyWith(
                                color: AppTheme.primaryColor,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),

                    const Spacer(),

                    // Location
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.location_on,
                          size: 16,
                          color: AppTheme.textLight,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          complaint.locationAddress?.split(',').first ??
                              'Unknown',
                          style: AppTextStyles.bodySmall.copyWith(
                            color: AppTheme.textLight,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),

                    // Images indicator
                    if (complaint.imageUrls.isNotEmpty) ...[
                      const SizedBox(width: 12),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.image,
                            size: 16,
                            color: AppTheme.textLight,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            complaint.imageUrls.length.toString(),
                            style: AppTextStyles.bodySmall.copyWith(
                              color: AppTheme.textLight,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPriorityIndicator(String priority) {
    Color color;
    switch (priority) {
      case AppConstants.priorityLow:
        color = AppTheme.priorityLow;
        break;
      case AppConstants.priorityMedium:
        color = AppTheme.priorityMedium;
        break;
      case AppConstants.priorityHigh:
        color = AppTheme.priorityHigh;
        break;
      case AppConstants.priorityCritical:
        color = AppTheme.priorityCritical;
        break;
      default:
        color = AppTheme.textLight;
    }

    return Container(
      width: 8,
      height: 8,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case AppConstants.statusPendingTriage:
        return AppTheme.warningColor;
      case AppConstants.statusAssigned:
        return AppTheme.infoColor;
      case AppConstants.statusInProgress:
        return AppTheme.primaryColor;
      case AppConstants.statusResolved:
        return AppTheme.successColor;
      case AppConstants.statusClosed:
        return AppTheme.textLight;
      case AppConstants.statusDuplicate:
        return AppTheme.textSecondary;
      default:
        return AppTheme.textLight;
    }
  }

  IconData _getCategoryIcon(String categoryName) {
    switch (categoryName.toLowerCase()) {
      case 'pothole':
        return Icons.construction;
      case 'water leak':
        return Icons.water_drop;
      case 'waste management':
        return Icons.delete;
      case 'street lighting':
        return Icons.lightbulb;
      case 'traffic signal':
        return Icons.traffic;
      case 'illegal dumping':
        return Icons.warning;
      case 'broken sign':
        return Icons.sign_language;
      case 'damaged road':
        return Icons.construction;
      case 'noise complaint':
        return Icons.volume_up;
      default:
        return Icons.report_problem;
    }
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays > 7) {
      return DateFormat('MMM d').format(date);
    } else if (difference.inDays > 0) {
      return '${difference.inDays}d ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours}h ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes}m ago';
    } else {
      return 'Just now';
    }
  }
}

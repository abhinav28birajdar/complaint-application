import 'package:flutter/material.dart';
import '../../../core/theme.dart';

class ComplaintDetailScreen extends StatelessWidget {
  final String complaintId;

  const ComplaintDetailScreen({super.key, required this.complaintId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Complaint Details'),
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.construction, size: 64, color: AppTheme.textLight),
            const SizedBox(height: 16),
            Text('Complaint Detail Screen', style: AppTextStyles.heading2),
            const SizedBox(height: 8),
            Text('ID: $complaintId', style: AppTextStyles.bodyMedium),
            const SizedBox(height: 16),
            Text(
              'This screen will show detailed information\nabout the complaint including images,\nlocation, status updates, and AI analysis.',
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppTheme.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

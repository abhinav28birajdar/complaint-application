import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../../providers/auth_provider.dart';
import '../../../providers/complaint_provider.dart';
import '../../../core/theme.dart';
import '../../../core/constants.dart';
import '../../../models/complaint.dart';
import '../../complaints/widgets/complaint_card.dart';

class StaffDashboard extends StatefulWidget {
  const StaffDashboard({super.key});

  @override
  State<StaffDashboard> createState() => _StaffDashboardState();
}

class _StaffDashboardState extends State<StaffDashboard>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  String _selectedStatus = 'all';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    _loadData();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _loadData() async {
    final complaintProvider = Provider.of<ComplaintProvider>(
      context,
      listen: false,
    );
    await complaintProvider.loadComplaints();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: const Text('Staff Dashboard'),
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.filter_list),
            onSelected: (status) {
              setState(() {
                _selectedStatus = status;
              });
              _filterComplaints(status);
            },
            itemBuilder: (context) => [
              const PopupMenuItem(value: 'all', child: Text('All Complaints')),
              const PopupMenuItem(
                value: AppConstants.statusPendingTriage,
                child: Text('Pending Triage'),
              ),
              const PopupMenuItem(
                value: AppConstants.statusAssigned,
                child: Text('Assigned'),
              ),
              const PopupMenuItem(
                value: AppConstants.statusInProgress,
                child: Text('In Progress'),
              ),
              const PopupMenuItem(
                value: AppConstants.statusResolved,
                child: Text('Resolved'),
              ),
            ],
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          indicatorColor: Colors.white,
          tabs: const [
            Tab(text: 'Dashboard'),
            Tab(text: 'Complaints'),
            Tab(text: 'Analytics'),
            Tab(text: 'Profile'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildDashboardTab(),
          _buildComplaintsTab(),
          _buildAnalyticsTab(),
          _buildProfileTab(),
        ],
      ),
    );
  }

  Widget _buildDashboardTab() {
    return Consumer<ComplaintProvider>(
      builder: (context, complaintProvider, child) {
        final complaints = complaintProvider.complaints;

        final pendingCount = complaints
            .where((c) => c.currentStatus == AppConstants.statusPendingTriage)
            .length;
        final assignedCount = complaints
            .where((c) => c.currentStatus == AppConstants.statusAssigned)
            .length;
        final inProgressCount = complaints
            .where((c) => c.currentStatus == AppConstants.statusInProgress)
            .length;
        final resolvedCount = complaints
            .where((c) => c.currentStatus == AppConstants.statusResolved)
            .length;

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Welcome Section
              Consumer<AuthProvider>(
                builder: (context, authProvider, child) {
                  return Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          AppTheme.primaryColor,
                          AppTheme.primaryColor.withOpacity(0.8),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Welcome back,',
                          style: AppTextStyles.bodyMedium.copyWith(
                            color: Colors.white.withOpacity(0.9),
                          ),
                        ),
                        Text(
                          authProvider.userProfile?.fullName ?? 'Staff',
                          style: AppTextStyles.heading2.copyWith(
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'You have ${pendingCount + assignedCount} pending complaints to review',
                          style: AppTextStyles.bodyMedium.copyWith(
                            color: Colors.white.withOpacity(0.9),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),

              const SizedBox(height: 24),

              // Statistics Cards
              Text('Overview', style: AppTextStyles.heading3),
              const SizedBox(height: 16),

              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 1.2,
                children: [
                  _buildStatCard(
                    'Pending Triage',
                    pendingCount.toString(),
                    Icons.pending_actions,
                    AppTheme.warningColor,
                  ),
                  _buildStatCard(
                    'Assigned',
                    assignedCount.toString(),
                    Icons.assignment,
                    AppTheme.infoColor,
                  ),
                  _buildStatCard(
                    'In Progress',
                    inProgressCount.toString(),
                    Icons.work,
                    AppTheme.primaryColor,
                  ),
                  _buildStatCard(
                    'Resolved',
                    resolvedCount.toString(),
                    Icons.check_circle,
                    AppTheme.successColor,
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Recent Complaints
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Recent Complaints', style: AppTextStyles.heading3),
                  TextButton(
                    onPressed: () {
                      _tabController.animateTo(1);
                    },
                    child: const Text('View All'),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              ...complaints.take(3).map((complaint) {
                return ComplaintCard(
                  complaint: complaint,
                  onTap: () {
                    context.push('/complaint-detail/${complaint.id}');
                  },
                );
              }),
            ],
          ),
        );
      },
    );
  }

  Widget _buildStatCard(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const Spacer(),
          Text(
            value,
            style: AppTextStyles.heading1.copyWith(
              color: color,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppTheme.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildComplaintsTab() {
    return Consumer<ComplaintProvider>(
      builder: (context, complaintProvider, child) {
        if (complaintProvider.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        List<Complaint> filteredComplaints = complaintProvider.complaints;
        if (_selectedStatus != 'all') {
          filteredComplaints = filteredComplaints
              .where((c) => c.currentStatus == _selectedStatus)
              .toList();
        }

        if (filteredComplaints.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.inbox_outlined, size: 64, color: Colors.grey[400]),
                const SizedBox(height: 16),
                Text(
                  'No complaints found',
                  style: AppTextStyles.bodyLarge.copyWith(
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          );
        }

        return RefreshIndicator(
          onRefresh: _loadData,
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: filteredComplaints.length,
            itemBuilder: (context, index) {
              final complaint = filteredComplaints[index];
              return ComplaintCard(
                complaint: complaint,
                onTap: () {
                  context.push('/complaint-detail/${complaint.id}');
                },
              );
            },
          ),
        );
      },
    );
  }

  Widget _buildAnalyticsTab() {
    return const Center(
      child: Text('Analytics coming soon...', style: AppTextStyles.bodyLarge),
    );
  }

  Widget _buildProfileTab() {
    return Consumer<AuthProvider>(
      builder: (context, authProvider, child) {
        final user = authProvider.userProfile;

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // Profile Header
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 40,
                      backgroundColor: AppTheme.primaryColor,
                      child: Text(
                        user?.fullName.substring(0, 1).toUpperCase() ?? 'S',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      user?.fullName ?? 'Staff',
                      style: AppTextStyles.heading2,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      user?.email ?? '',
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: AppTheme.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppTheme.infoColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        'Staff Member',
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppTheme.infoColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Sign Out Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () async {
                    await authProvider.signOut();
                    if (mounted) {
                      context.go('/login');
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.errorColor,
                  ),
                  child: const Text('Sign Out'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _filterComplaints(String status) async {
    final complaintProvider = Provider.of<ComplaintProvider>(
      context,
      listen: false,
    );
    if (status == 'all') {
      await complaintProvider.loadComplaints();
    } else {
      await complaintProvider.loadComplaints(status: status);
    }
  }
}

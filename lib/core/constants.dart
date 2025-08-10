class AppConstants {
  // Supabase Configuration
  static const String supabaseUrl = 'https://bwhxkfenutwqmwsbamct.supabase.co';
  static const String supabaseAnonKey =
      'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImJ3aHhrZmVudXR3cW13c2JhbWN0Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTQzOTY4MDUsImV4cCI6MjA2OTk3MjgwNX0.nst6Noo2J0paQOq4guQpAzUwsk52Z1YaMNoBKfBX1oI';

  // App Information
  static const String appName = 'CitySense AI';
  static const String appVersion = '1.0.0';

  // API Endpoints
  static const String nlpClassifierEndpoint = '/ai-nlp-classifier';
  static const String visionAnalyzerEndpoint = '/ai-vision-analyzer';
  static const String prioritizerEndpoint = '/ai-complaint-prioritizer';
  static const String duplicateDetectorEndpoint = '/ai-duplicate-detector';

  // Storage Buckets
  static const String complaintImagesBucket = 'complaint-images';

  // Complaint Categories
  static const List<String> complaintCategories = [
    'Pothole',
    'Water Leak',
    'Waste Management',
    'Street Lighting',
    'Traffic Signal',
    'Illegal Dumping',
    'Broken Sign',
    'Damaged Road',
    'Noise Complaint',
    'Other',
  ];

  // Complaint Statuses
  static const String statusPendingTriage = 'Pending Triage';
  static const String statusAssigned = 'Assigned';
  static const String statusInProgress = 'In Progress';
  static const String statusResolved = 'Resolved';
  static const String statusClosed = 'Closed';
  static const String statusDuplicate = 'Duplicate';

  // User Roles
  static const String roleCitizen = 'citizen';
  static const String roleStaff = 'staff';
  static const String roleAdmin = 'admin';

  // Priority Levels
  static const String priorityLow = 'Low';
  static const String priorityMedium = 'Medium';
  static const String priorityHigh = 'High';
  static const String priorityCritical = 'Critical';

  // Map Configuration
  static const double defaultLatitude = 37.7749;
  static const double defaultLongitude = -122.4194;
  static const double defaultZoom = 13.0;
  static const double duplicateDetectionRadius = 100.0; // meters

  // Timeouts
  static const Duration apiTimeout = Duration(seconds: 30);
  static const Duration uploadTimeout = Duration(minutes: 2);
}

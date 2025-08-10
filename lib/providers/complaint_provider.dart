import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';
import '../services/supabase_service.dart';
import '../services/ai_service.dart';
import '../services/location_service.dart';
import '../core/constants.dart';
import '../models/complaint.dart' as complaint_models;

class ComplaintProvider extends ChangeNotifier {
  final _supabase = SupabaseService.instance;
  final _aiService = AIService.instance;
  final _locationService = LocationService.instance;

  List<complaint_models.Complaint> _complaints = [];
  List<complaint_models.Complaint> _myComplaints = [];
  List<complaint_models.Category> _categories = [];
  List<complaint_models.Department> _departments = [];

  bool _isLoading = false;
  String? _errorMessage;

  List<complaint_models.Complaint> get complaints => _complaints;
  List<complaint_models.Complaint> get myComplaints => _myComplaints;
  List<complaint_models.Category> get categories => _categories;
  List<complaint_models.Department> get departments => _departments;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  ComplaintProvider() {
    _loadCategories();
    _loadDepartments();
  }

  Future<void> loadComplaints({String? status, String? category}) async {
    try {
      _setLoading(true);
      _clearError();

      var query = _supabase.complaints.select('''
            *,
            categories(*),
            departments(*),
            created_by_user:profiles!created_by(*)
          ''');

      if (status != null) {
        query = query.eq('current_status', status);
      }

      if (category != null) {
        query = query.eq('category_id', category);
      }

      final response = await query.order('created_at', ascending: false);

      _complaints = response
          .map<complaint_models.Complaint>(
            (json) => complaint_models.Complaint.fromJson(json),
          )
          .toList();

      notifyListeners();
    } catch (e) {
      _setError(e.toString());
    } finally {
      _setLoading(false);
    }
  }

  Future<void> loadMyComplaints(String userId) async {
    try {
      _setLoading(true);
      _clearError();

      final response = await _supabase.complaints
          .select('''
            *,
            categories(*),
            departments(*)
          ''')
          .eq('created_by', userId)
          .order('created_at', ascending: false);

      _myComplaints = response
          .map<complaint_models.Complaint>(
            (json) => complaint_models.Complaint.fromJson(json),
          )
          .toList();

      notifyListeners();
    } catch (e) {
      _setError(e.toString());
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> submitComplaint({
    required String title,
    required String description,
    required double latitude,
    required double longitude,
    required String userId,
    List<XFile>? images,
  }) async {
    try {
      _setLoading(true);
      _clearError();

      // Get address from coordinates
      final address = await _locationService.getAddressFromCoordinates(
        latitude: latitude,
        longitude: longitude,
      );

      // Upload images if any
      List<String> imageUrls = [];
      if (images != null && images.isNotEmpty) {
        for (final image in images) {
          final bytes = await image.readAsBytes();
          final fileName =
              '${DateTime.now().millisecondsSinceEpoch}_${image.name}';
          final imageUrl = await _supabase.uploadComplaintImage(
            fileName: fileName,
            fileBytes: Uint8List.fromList(bytes),
          );
          imageUrls.add(imageUrl);
        }
      }

      // Classify text using AI
      final textClassification = await _aiService.classifyComplaintText(
        description,
      );

      // Analyze images using AI
      Map<String, dynamic>? imageAnalysis;
      if (imageUrls.isNotEmpty) {
        imageAnalysis = await _aiService.analyzeComplaintImage(imageUrls.first);
      }

      // Find matching category
      String? categoryId;
      if (textClassification != null) {
        final categoryName = textClassification['category'];
        final category = _categories.firstWhere(
          (cat) => cat.name == categoryName,
          orElse: () => _categories.firstWhere((cat) => cat.name == 'Other'),
        );
        categoryId = category.id;
      }

      // Create complaint data
      final complaintData = {
        'created_by': userId,
        'title': title,
        'description': description,
        'latitude': latitude,
        'longitude': longitude,
        'location_address': address,
        'category_id': categoryId,
        'ai_predicted_category': textClassification?['category'],
        'ai_severity_score': imageAnalysis?['severity_estimate'] ?? 0.5,
        'current_status': AppConstants.statusPendingTriage,
        'image_urls': imageUrls,
        'created_at': DateTime.now().toIso8601String(),
        'updated_at': DateTime.now().toIso8601String(),
      };

      // Check for duplicates
      if (categoryId != null) {
        final duplicateCheck = await _aiService.detectDuplicateComplaint(
          complaintText: description,
          latitude: latitude,
          longitude: longitude,
          categoryId: categoryId,
        );

        if (duplicateCheck != null && duplicateCheck['is_duplicate'] == true) {
          complaintData['current_status'] = AppConstants.statusDuplicate;
          complaintData['is_duplicate_of'] =
              duplicateCheck['duplicate_of_complaint_id'];
        }
      }

      // Calculate priority
      final priority = await _aiService.prioritizeComplaint(
        complaintData: complaintData,
      );

      if (priority != null) {
        complaintData['priority_score'] = priority['priority_score'];
        complaintData['urgency_level'] = priority['urgency_level'];
      }

      // Insert complaint
      await _supabase.complaints.insert(complaintData);

      return true;
    } catch (e) {
      _setError(e.toString());
      return false;
    } finally {
      _setLoading(false);
    }
  }

  Future<complaint_models.Complaint?> getComplaintById(String id) async {
    try {
      final response = await _supabase.complaints
          .select('''
            *,
            categories(*),
            departments(*),
            created_by_user:profiles!created_by(*),
            assigned_to_staff:profiles!assigned_to_staff_id(*)
          ''')
          .eq('id', id)
          .single();

      return complaint_models.Complaint.fromJson(response);
    } catch (e) {
      _setError(e.toString());
      return null;
    }
  }

  Future<bool> updateComplaintStatus({
    required String complaintId,
    required String newStatus,
    required String updatedBy,
    String? notes,
    String? assignedToStaffId,
    String? assignedToDepartmentId,
  }) async {
    try {
      _setLoading(true);
      _clearError();

      // Update complaint
      final updateData = {
        'current_status': newStatus,
        'updated_at': DateTime.now().toIso8601String(),
      };

      if (assignedToStaffId != null) {
        updateData['assigned_to_staff_id'] = assignedToStaffId;
      }

      if (assignedToDepartmentId != null) {
        updateData['assigned_to_department_id'] = assignedToDepartmentId;
      }

      if (newStatus == AppConstants.statusResolved) {
        updateData['resolved_at'] = DateTime.now().toIso8601String();
      }

      await _supabase.complaints.update(updateData).eq('id', complaintId);

      // Add complaint update record
      await _supabase.complaintUpdates.insert({
        'complaint_id': complaintId,
        'updated_by': updatedBy,
        'new_status': newStatus,
        'notes': notes,
        'created_at': DateTime.now().toIso8601String(),
      });

      return true;
    } catch (e) {
      _setError(e.toString());
      return false;
    } finally {
      _setLoading(false);
    }
  }

  Future<void> _loadCategories() async {
    try {
      final response = await _supabase.categories.select();
      _categories = response
          .map<complaint_models.Category>(
            (json) => complaint_models.Category.fromJson(json),
          )
          .toList();
      notifyListeners();
    } catch (e) {
      print('Error loading categories: $e');
    }
  }

  Future<void> _loadDepartments() async {
    try {
      final response = await _supabase.departments.select();
      _departments = response
          .map<complaint_models.Department>(
            (json) => complaint_models.Department.fromJson(json),
          )
          .toList();
      notifyListeners();
    } catch (e) {
      print('Error loading departments: $e');
    }
  }

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void _setError(String error) {
    _errorMessage = error;
    notifyListeners();
  }

  void _clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}

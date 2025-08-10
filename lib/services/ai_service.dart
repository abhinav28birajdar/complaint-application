import 'supabase_service.dart';

class AIService {
  static AIService? _instance;
  static AIService get instance => _instance ??= AIService._();

  AIService._();

  final _supabase = SupabaseService.instance;

  Future<Map<String, dynamic>?> classifyComplaintText(String text) async {
    try {
      final response = await _supabase.invokeFunction(
        'ai-nlp-classifier',
        body: {'complaint_text': text},
      );

      if (response.status == 200) {
        return response.data as Map<String, dynamic>;
      }

      return null;
    } catch (e) {
      print('Error classifying text: $e');
      // Fallback to simple keyword-based classification
      return _fallbackTextClassification(text);
    }
  }

  Future<Map<String, dynamic>?> analyzeComplaintImage(String imageUrl) async {
    try {
      final response = await _supabase.invokeFunction(
        'ai-vision-analyzer',
        body: {'image_url': imageUrl},
      );

      if (response.status == 200) {
        return response.data as Map<String, dynamic>;
      }

      return null;
    } catch (e) {
      print('Error analyzing image: $e');
      // Fallback to basic image analysis
      return _fallbackImageAnalysis();
    }
  }

  Future<Map<String, dynamic>?> prioritizeComplaint({
    required Map<String, dynamic> complaintData,
  }) async {
    try {
      final response = await _supabase.invokeFunction(
        'ai-complaint-prioritizer',
        body: complaintData,
      );

      if (response.status == 200) {
        return response.data as Map<String, dynamic>;
      }

      return null;
    } catch (e) {
      print('Error prioritizing complaint: $e');
      // Fallback to rule-based prioritization
      return _fallbackPrioritization(complaintData);
    }
  }

  Future<Map<String, dynamic>?> detectDuplicateComplaint({
    required String complaintText,
    required double latitude,
    required double longitude,
    required String categoryId,
  }) async {
    try {
      final response = await _supabase.invokeFunction(
        'ai-duplicate-detector',
        body: {
          'new_complaint_text': complaintText,
          'new_latitude': latitude,
          'new_longitude': longitude,
          'new_category_id': categoryId,
        },
      );

      if (response.status == 200) {
        return response.data as Map<String, dynamic>;
      }

      return null;
    } catch (e) {
      print('Error detecting duplicates: $e');
      // Fallback to simple duplicate detection
      return _fallbackDuplicateDetection(latitude, longitude, categoryId);
    }
  }

  // Fallback methods for when AI services are unavailable
  Map<String, dynamic> _fallbackTextClassification(String text) {
    final lowerText = text.toLowerCase();
    String category = 'Other';
    List<String> keywords = [];
    List<String> severityKeywords = [];

    // Simple keyword matching
    if (lowerText.contains('pothole') ||
        lowerText.contains('hole') ||
        lowerText.contains('road')) {
      category = 'Pothole';
      keywords = ['road', 'hole'];
    } else if (lowerText.contains('water') ||
        lowerText.contains('leak') ||
        lowerText.contains('pipe')) {
      category = 'Water Leak';
      keywords = ['water', 'leak'];
    } else if (lowerText.contains('waste') ||
        lowerText.contains('garbage') ||
        lowerText.contains('trash')) {
      category = 'Waste Management';
      keywords = ['waste', 'garbage'];
    } else if (lowerText.contains('light') ||
        lowerText.contains('lamp') ||
        lowerText.contains('street')) {
      category = 'Street Lighting';
      keywords = ['light', 'street'];
    }

    // Check for severity indicators
    if (lowerText.contains('urgent') ||
        lowerText.contains('dangerous') ||
        lowerText.contains('emergency')) {
      severityKeywords = ['urgent', 'dangerous'];
    }

    return {
      'category': category,
      'keywords': keywords,
      'severity_keywords': severityKeywords,
    };
  }

  Map<String, dynamic> _fallbackImageAnalysis() {
    return {
      'problem_type': 'Unknown',
      'severity_estimate': 0.5,
      'detected_objects': [],
    };
  }

  Map<String, dynamic> _fallbackPrioritization(
    Map<String, dynamic> complaintData,
  ) {
    double priorityScore = 0.5;
    String urgencyLevel = 'Medium';

    // Simple rule-based prioritization
    final category = complaintData['category'] ?? '';
    final severityScore = complaintData['ai_severity_score'] ?? 0.5;

    if (category == 'Water Leak' || category == 'Traffic Signal') {
      priorityScore = 0.8;
      urgencyLevel = 'High';
    } else if (category == 'Pothole' || category == 'Street Lighting') {
      priorityScore = 0.6;
      urgencyLevel = 'Medium';
    }

    // Adjust based on severity
    if (severityScore > 0.7) {
      priorityScore = (priorityScore + 0.3).clamp(0.0, 1.0);
      if (priorityScore > 0.8) urgencyLevel = 'High';
      if (priorityScore > 0.9) urgencyLevel = 'Critical';
    }

    return {'priority_score': priorityScore, 'urgency_level': urgencyLevel};
  }

  Future<Map<String, dynamic>> _fallbackDuplicateDetection(
    double latitude,
    double longitude,
    String categoryId,
  ) async {
    // Simple geospatial duplicate detection
    // This would typically query the database for nearby complaints
    return {
      'is_duplicate': false,
      'duplicate_of_complaint_id': null,
      'similarity_score': 0.0,
    };
  }
}

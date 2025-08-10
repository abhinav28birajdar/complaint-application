import 'user_profile.dart';

class Complaint {
  final String id;
  final String createdBy;
  final String title;
  final String description;
  final double latitude;
  final double longitude;
  final String? locationAddress;
  final String? categoryId;
  final String? aiPredictedCategory;
  final double? aiSeverityScore;
  final String currentStatus;
  final String? assignedToDepartmentId;
  final String? assignedToStaffId;
  final List<String> imageUrls;
  final String? isDuplicateOf;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? resolvedAt;
  final double? priorityScore;
  final String? urgencyLevel;

  // Related data
  final UserProfile? createdByUser;
  final Category? category;
  final Department? assignedToDepartment;
  final UserProfile? assignedToStaff;

  Complaint({
    required this.id,
    required this.createdBy,
    required this.title,
    required this.description,
    required this.latitude,
    required this.longitude,
    this.locationAddress,
    this.categoryId,
    this.aiPredictedCategory,
    this.aiSeverityScore,
    required this.currentStatus,
    this.assignedToDepartmentId,
    this.assignedToStaffId,
    required this.imageUrls,
    this.isDuplicateOf,
    required this.createdAt,
    required this.updatedAt,
    this.resolvedAt,
    this.priorityScore,
    this.urgencyLevel,
    this.createdByUser,
    this.category,
    this.assignedToDepartment,
    this.assignedToStaff,
  });

  factory Complaint.fromJson(Map<String, dynamic> json) {
    return Complaint(
      id: json['id'],
      createdBy: json['created_by'],
      title: json['title'],
      description: json['description'],
      latitude: json['latitude'].toDouble(),
      longitude: json['longitude'].toDouble(),
      locationAddress: json['location_address'],
      categoryId: json['category_id'],
      aiPredictedCategory: json['ai_predicted_category'],
      aiSeverityScore: json['ai_severity_score']?.toDouble(),
      currentStatus: json['current_status'],
      assignedToDepartmentId: json['assigned_to_department_id'],
      assignedToStaffId: json['assigned_to_staff_id'],
      imageUrls: List<String>.from(json['image_urls'] ?? []),
      isDuplicateOf: json['is_duplicate_of'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
      resolvedAt: json['resolved_at'] != null
          ? DateTime.parse(json['resolved_at'])
          : null,
      priorityScore: json['priority_score']?.toDouble(),
      urgencyLevel: json['urgency_level'],
      createdByUser: json['created_by_user'] != null
          ? UserProfile.fromJson(json['created_by_user'])
          : null,
      category: json['categories'] != null
          ? Category.fromJson(json['categories'])
          : null,
      assignedToDepartment: json['departments'] != null
          ? Department.fromJson(json['departments'])
          : null,
      assignedToStaff: json['assigned_to_staff'] != null
          ? UserProfile.fromJson(json['assigned_to_staff'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'created_by': createdBy,
      'title': title,
      'description': description,
      'latitude': latitude,
      'longitude': longitude,
      'location_address': locationAddress,
      'category_id': categoryId,
      'ai_predicted_category': aiPredictedCategory,
      'ai_severity_score': aiSeverityScore,
      'current_status': currentStatus,
      'assigned_to_department_id': assignedToDepartmentId,
      'assigned_to_staff_id': assignedToStaffId,
      'image_urls': imageUrls,
      'is_duplicate_of': isDuplicateOf,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
      'resolved_at': resolvedAt?.toIso8601String(),
      'priority_score': priorityScore,
      'urgency_level': urgencyLevel,
    };
  }

  Complaint copyWith({
    String? id,
    String? createdBy,
    String? title,
    String? description,
    double? latitude,
    double? longitude,
    String? locationAddress,
    String? categoryId,
    String? aiPredictedCategory,
    double? aiSeverityScore,
    String? currentStatus,
    String? assignedToDepartmentId,
    String? assignedToStaffId,
    List<String>? imageUrls,
    String? isDuplicateOf,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? resolvedAt,
    double? priorityScore,
    String? urgencyLevel,
    UserProfile? createdByUser,
    Category? category,
    Department? assignedToDepartment,
    UserProfile? assignedToStaff,
  }) {
    return Complaint(
      id: id ?? this.id,
      createdBy: createdBy ?? this.createdBy,
      title: title ?? this.title,
      description: description ?? this.description,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      locationAddress: locationAddress ?? this.locationAddress,
      categoryId: categoryId ?? this.categoryId,
      aiPredictedCategory: aiPredictedCategory ?? this.aiPredictedCategory,
      aiSeverityScore: aiSeverityScore ?? this.aiSeverityScore,
      currentStatus: currentStatus ?? this.currentStatus,
      assignedToDepartmentId:
          assignedToDepartmentId ?? this.assignedToDepartmentId,
      assignedToStaffId: assignedToStaffId ?? this.assignedToStaffId,
      imageUrls: imageUrls ?? this.imageUrls,
      isDuplicateOf: isDuplicateOf ?? this.isDuplicateOf,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      resolvedAt: resolvedAt ?? this.resolvedAt,
      priorityScore: priorityScore ?? this.priorityScore,
      urgencyLevel: urgencyLevel ?? this.urgencyLevel,
      createdByUser: createdByUser ?? this.createdByUser,
      category: category ?? this.category,
      assignedToDepartment: assignedToDepartment ?? this.assignedToDepartment,
      assignedToStaff: assignedToStaff ?? this.assignedToStaff,
    );
  }
}

class Category {
  final String id;
  final String name;
  final String? description;

  Category({required this.id, required this.name, this.description});

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['id'],
      name: json['name'],
      description: json['description'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name, 'description': description};
  }
}

class Department {
  final String id;
  final String name;
  final String? description;

  Department({required this.id, required this.name, this.description});

  factory Department.fromJson(Map<String, dynamic> json) {
    return Department(
      id: json['id'],
      name: json['name'],
      description: json['description'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name, 'description': description};
  }
}

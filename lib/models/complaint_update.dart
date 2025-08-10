import 'user_profile.dart';

class ComplaintUpdate {
  final String id;
  final String complaintId;
  final String updatedBy;
  final String newStatus;
  final String? notes;
  final DateTime createdAt;

  // Related data
  final UserProfile? updatedByUser;

  ComplaintUpdate({
    required this.id,
    required this.complaintId,
    required this.updatedBy,
    required this.newStatus,
    this.notes,
    required this.createdAt,
    this.updatedByUser,
  });

  factory ComplaintUpdate.fromJson(Map<String, dynamic> json) {
    return ComplaintUpdate(
      id: json['id'],
      complaintId: json['complaint_id'],
      updatedBy: json['updated_by'],
      newStatus: json['new_status'],
      notes: json['notes'],
      createdAt: DateTime.parse(json['created_at']),
      updatedByUser: json['updated_by_user'] != null
          ? UserProfile.fromJson(json['updated_by_user'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'complaint_id': complaintId,
      'updated_by': updatedBy,
      'new_status': newStatus,
      'notes': notes,
      'created_at': createdAt.toIso8601String(),
    };
  }
}

class CitizenFeedback {
  final String id;
  final String complaintId;
  final String userId;
  final String feedbackType;
  final String? comments;
  final DateTime createdAt;

  // Related data
  final UserProfile? user;

  CitizenFeedback({
    required this.id,
    required this.complaintId,
    required this.userId,
    required this.feedbackType,
    this.comments,
    required this.createdAt,
    this.user,
  });

  factory CitizenFeedback.fromJson(Map<String, dynamic> json) {
    return CitizenFeedback(
      id: json['id'],
      complaintId: json['complaint_id'],
      userId: json['user_id'],
      feedbackType: json['feedback_type'],
      comments: json['comments'],
      createdAt: DateTime.parse(json['created_at']),
      user: json['user'] != null ? UserProfile.fromJson(json['user']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'complaint_id': complaintId,
      'user_id': userId,
      'feedback_type': feedbackType,
      'comments': comments,
      'created_at': createdAt.toIso8601String(),
    };
  }
}

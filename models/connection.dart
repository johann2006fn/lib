import 'package:cloud_firestore/cloud_firestore.dart';

class MentorshipConnection {
  final String id;
  final String mentorId;
  final String studentId;
  final String status; // 'pending', 'accepted', 'rejected'
  final DateTime createdAt;
  final String mentorName;
  final String mentorSubtitle;
  final List<String> mentorTags;

  MentorshipConnection({
    required this.id,
    required this.mentorId,
    required this.studentId,
    required this.status,
    required this.createdAt,
    this.mentorName = '',
    this.mentorSubtitle = '',
    this.mentorTags = const [],
  });

  factory MentorshipConnection.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    return MentorshipConnection(
      id: doc.id,
      mentorId: data['mentorId'] ?? '',
      studentId: data['studentId'] ?? '',
      status: data['status'] ?? 'pending',
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      mentorName: data['mentorName'] ?? '',
      mentorSubtitle: data['mentorSubtitle'] ?? '',
      mentorTags: List<String>.from(data['mentorTags'] ?? []),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'mentorId': mentorId,
      'studentId': studentId,
      'status': status,
      'createdAt': Timestamp.fromDate(createdAt),
      'mentorName': mentorName,
      'mentorSubtitle': mentorSubtitle,
      'mentorTags': mentorTags,
    };
  }
}

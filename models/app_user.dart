import 'package:cloud_firestore/cloud_firestore.dart';

class AppUser {
  final String id;
  final String name;
  final String role; // 'student' or 'mentor'
  final String? profileImageUrl;
  final String? subtitle; // e.g., 'Computer Science • Class of 2025' or 'SR. ENGINEER'
  final List<String> tags;
  final String? experience; // e.g., '8y'
  final String? mentees; // e.g., '50+'

  AppUser({
    required this.id,
    required this.name,
    required this.role,
    this.profileImageUrl,
    this.subtitle,
    this.tags = const [],
    this.experience,
    this.mentees,
  });

  factory AppUser.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    return AppUser(
      id: doc.id,
      name: data['name'] ?? '',
      role: data['role'] ?? 'student',
      profileImageUrl: data['profileImageUrl'],
      subtitle: data['subtitle'],
      tags: List<String>.from(data['tags'] ?? []),
      experience: data['experience'],
      mentees: data['mentees'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'role': role,
      'profileImageUrl': profileImageUrl,
      'subtitle': subtitle,
      'tags': tags,
      'experience': experience,
      'mentees': mentees,
    };
  }
}

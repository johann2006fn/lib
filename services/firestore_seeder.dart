import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirestoreSeeder {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Future<void> seedAll() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;

    // Check if already seeded
    final check = await _db.collection('users').doc(uid).get();
    if (check.exists) return;

    // 1. Create the current user (Johann)
    await _db.collection('users').doc(uid).set({
      'name': 'Johann',
      'role': 'student',
      'subtitle': 'Computer Science • Class of 2025',
      'tags': ['Flutter', 'Firebase'],
      'experience': null,
      'mentees': null,
    });

    // 2. Create sample mentors
    final mentorIds = <String>[];
    final mentors = [
      {
        'name': 'Vikram Singh',
        'role': 'mentor',
        'subtitle': 'SR. ENGINEER',
        'tags': ['Java', 'System Design'],
        'experience': '8y',
        'mentees': '50+',
      },
      {
        'name': 'Priya Sharma',
        'role': 'mentor',
        'subtitle': 'ALUMNI, CS',
        'tags': ['Python', 'AI/ML'],
        'experience': '3y',
        'mentees': '120+',
      },
      {
        'name': 'Ananya Iyer',
        'role': 'mentor',
        'subtitle': 'FULL STACK LEAD',
        'tags': ['React', 'Node.js'],
        'experience': '12y',
        'mentees': '200+',
      },
      {
        'name': 'Rohan Gupta',
        'role': 'mentor',
        'subtitle': 'DATA SCIENTIST',
        'tags': ['Data Science', 'Python'],
        'experience': '5y',
        'mentees': '80+',
      },
      {
        'name': 'Prof. Rajesh Khanna',
        'role': 'mentor',
        'subtitle': 'Computer Science • PhD, Stanford',
        'tags': ['AI/ML', 'Data Science'],
        'experience': '15y',
        'mentees': '300+',
      },
    ];

    for (final mentor in mentors) {
      final doc = await _db.collection('users').add(mentor);
      mentorIds.add(doc.id);
    }

    // 3. Create sessions
    await _db.collection('sessions').add({
      'mentorId': mentorIds[4], // Prof. Rajesh Khanna
      'studentId': uid,
      'topic': 'Career Path Guidance',
      'mentorName': 'Prof. Rajesh Khanna',
      'scheduledTime': Timestamp.fromDate(
        DateTime.now().add(const Duration(hours: 2)),
      ),
      'status': 'upcoming',
    });

    await _db.collection('sessions').add({
      'mentorId': mentorIds[0], // Vikram Singh
      'studentId': uid,
      'topic': 'System Design Basics',
      'mentorName': 'Vikram Singh',
      'scheduledTime': Timestamp.fromDate(
        DateTime.now().add(const Duration(days: 3)),
      ),
      'status': 'upcoming',
    });

    // 4. Create connections (pending + accepted)
    await _db.collection('connections').add({
      'mentorId': mentorIds[4],
      'studentId': uid,
      'status': 'pending',
      'mentorName': 'Prof. Rajesh Khanna',
      'mentorSubtitle': 'Computer Science • PhD, Stanford',
      'mentorTags': ['AI/ML', 'DATA SCIENCE'],
      'createdAt': Timestamp.fromDate(
        DateTime.now().subtract(const Duration(days: 2)),
      ),
    });

    await _db.collection('connections').add({
      'mentorId': mentorIds[1],
      'studentId': uid,
      'status': 'pending',
      'mentorName': 'Priya Sharma',
      'mentorSubtitle': 'ALUMNI, CS • Python Expert',
      'mentorTags': ['PYTHON', 'AI/ML'],
      'createdAt': Timestamp.fromDate(
        DateTime.now().subtract(const Duration(days: 7)),
      ),
    });

    await _db.collection('connections').add({
      'mentorId': mentorIds[2],
      'studentId': uid,
      'status': 'accepted',
      'mentorName': 'Ananya Iyer',
      'mentorSubtitle': 'Full Stack Lead • 12y experience',
      'mentorTags': ['REACT', 'NODE.JS'],
      'createdAt': Timestamp.fromDate(
        DateTime.now().subtract(const Duration(days: 14)),
      ),
    });

    // 5. Create chats
    final chat1 = await _db.collection('chats').add({
      'participantIds': [uid, mentorIds[4]],
      'lastMessage': 'Here is the updated syllabus for the Data Structures course.',
      'lastUpdated': Timestamp.fromDate(DateTime.now().subtract(const Duration(hours: 1))),
      'otherUserName': 'Prof. Rajesh Khanna',
    });

    // Add messages to chat1
    await _db.collection('chats').doc(chat1.id).collection('messages').add({
      'chatId': chat1.id,
      'senderId': mentorIds[4],
      'content': 'Here is the updated syllabus for the Data Structures course. Let me know if you have any questions.',
      'timestamp': Timestamp.fromDate(DateTime.now().subtract(const Duration(hours: 1))),
    });
    await _db.collection('chats').doc(chat1.id).collection('messages').add({
      'chatId': chat1.id,
      'senderId': uid,
      'content': 'Thank you Professor! I will review it today.',
      'timestamp': Timestamp.fromDate(DateTime.now().subtract(const Duration(minutes: 30))),
    });

    final chat2 = await _db.collection('chats').add({
      'participantIds': [uid, mentorIds[2]],
      'lastMessage': 'Thanks for the mentorship session! It was really helpful.',
      'lastUpdated': Timestamp.fromDate(DateTime.now().subtract(const Duration(days: 1))),
      'otherUserName': 'Ananya Iyer',
    });

    await _db.collection('chats').doc(chat2.id).collection('messages').add({
      'chatId': chat2.id,
      'senderId': uid,
      'content': 'Thanks for the mentorship session! It was really helpful.',
      'timestamp': Timestamp.fromDate(DateTime.now().subtract(const Duration(days: 1))),
    });

    final chat3 = await _db.collection('chats').add({
      'participantIds': [uid, mentorIds[0]],
      'lastMessage': 'Are you free for a quick call regarding the internship?',
      'lastUpdated': Timestamp.fromDate(DateTime.now().subtract(const Duration(days: 2))),
      'otherUserName': 'Vikram Singh',
    });

    await _db.collection('chats').doc(chat3.id).collection('messages').add({
      'chatId': chat3.id,
      'senderId': mentorIds[0],
      'content': 'Are you free for a quick call regarding the internship opportunity?',
      'timestamp': Timestamp.fromDate(DateTime.now().subtract(const Duration(days: 2))),
    });
  }
}

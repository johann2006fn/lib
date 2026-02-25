import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/connection.dart';

class ConnectionRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Stream<List<MentorshipConnection>> getPendingRequests(String userId) {
    return _firestore
        .collection('connections')
        .where('studentId', isEqualTo: userId)
        .where('status', isEqualTo: 'pending')
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) => MentorshipConnection.fromFirestore(doc)).toList();
    });
  }

  Stream<List<MentorshipConnection>> getActiveMentors(String userId) {
    return _firestore
        .collection('connections')
        .where('studentId', isEqualTo: userId)
        .where('status', isEqualTo: 'accepted')
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) => MentorshipConnection.fromFirestore(doc)).toList();
    });
  }

  Future<void> requestMentorship(MentorshipConnection connection) async {
    await _firestore.collection('connections').add(connection.toMap());
  }
  
  Future<void> updateConnectionStatus(String connectionId, String status) async {
    await _firestore.collection('connections').doc(connectionId).update({'status': status});
  }
}

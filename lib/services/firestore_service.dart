
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/match_model.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Collection reference
  CollectionReference get _matchesRef => _db.collection('matches');

  // Stream of match lists
  Stream<List<MatchModel>> getMatches() {
    return _matchesRef.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return MatchModel.fromMap(doc.data() as Map<String, dynamic>, doc.id);
      }).toList();
    });
  }

  // Get single match stream
  Stream<MatchModel> getMatchStream(String id) {
    return _matchesRef.doc(id).snapshots().map((doc) {
      return MatchModel.fromMap(doc.data() as Map<String, dynamic>, doc.id);
    });
  }

  // For testing/admin: add a mock match
  Future<void> addMockMatch() async {
    await _matchesRef.add({
      'team1': 'India',
      'team2': 'Australia',
      'score1': '250/4',
      'score2': '120/2',
      'overs': '35.2',
      'status': 'Live',
      'toss': 'India won the toss and elected to bat',
      'timestamp': FieldValue.serverTimestamp(),
    });
  }
}

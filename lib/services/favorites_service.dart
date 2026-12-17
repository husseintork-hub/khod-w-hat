
import 'package:cloud_firestore/cloud_firestore.dart';
/// مفضلة محفوظة في Firestore - المرحلة 3
class FavoritesService {
  final _db = FirebaseFirestore.instance;
  Future<void> toggle(String userId, String adId) async {
    final doc = _db.collection('users').doc(userId).collection('favorites').doc(adId);
    final snap = await doc.get();
    if (snap.exists) { await doc.delete(); } else { await doc.set({'adId': adId, 'createdAt': FieldValue.serverTimestamp()}); }
  }
  Stream<List<String>> favoritesStream(String userId) => _db.collection('users').doc(userId).collection('favorites').snapshots().map((s) => s.docs.map((d) => d.id).toList());
}

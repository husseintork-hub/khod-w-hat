
import 'package:cloud_firestore/cloud_firestore.dart';
/// تقييم من 1 لـ 5 بعد إتمام العملية - المرحلة 3
class RatingService {
  final _db = FirebaseFirestore.instance;
  Future<void> rate({required String toUserId, required String fromUserId, required int stars, String? comment, required String adId}) async {
    assert(stars >= 1 && stars <= 5);
    await _db.collection('ratings').add({'toUserId': toUserId, 'fromUserId': fromUserId, 'stars': stars, 'comment': comment ?? '', 'adId': adId, 'createdAt': FieldValue.serverTimestamp()});
    // تحديث متوسط التقييم
    final snap = await _db.collection('ratings').where('toUserId', isEqualTo: toUserId).get();
    final avg = snap.docs.map((d) => (d['stars'] as num).toDouble()).reduce((a,b)=>a+b) / snap.docs.length;
    await _db.collection('users').doc(toUserId).update({'rating': avg, 'ratingsCount': snap.docs.length});
  }
}

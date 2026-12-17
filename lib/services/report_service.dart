
import 'package:cloud_firestore/cloud_firestore.dart';
/// بلاغ عن إعلان - المرحلة 3
class ReportService {
  final _db = FirebaseFirestore.instance;
  Future<void> reportAd({required String adId, required String reporterId, required String reason}) async {
    await _db.collection('reports').add({'adId': adId, 'reporterId': reporterId, 'reason': reason, 'status': 'pending', 'createdAt': FieldValue.serverTimestamp()});
  }
}


import 'package:cloud_firestore/cloud_firestore.dart';
/// لوحة المشرف - المرحلة 4
/// المشرف فقط هو من يوافق / يرفض / يحذف / يميز
class AdminService {
  final _db = FirebaseFirestore.instance;
  // إحصائيات
  Future<Map<String,int>> stats() async {
    final users = await _db.collection('users').count().get();
    final ads = await _db.collection('ads').count().get();
    final reports = await _db.collection('reports').where('status', isEqualTo:'pending').count().get();
    final pending = await _db.collection('ads').where('status', isEqualTo:'pending').count().get();
    return {'users': users.count ?? 0, 'ads': ads.count ?? 0, 'reports': reports.count ?? 0, 'pending': pending.count ?? 0};
  }
  Stream<QuerySnapshot> pendingAds() => _db.collection('ads').where('status', isEqualTo:'pending').orderBy('createdAt', descending:true).snapshots();
  Stream<QuerySnapshot> pendingReports() => _db.collection('reports').where('status', isEqualTo:'pending').orderBy('createdAt', descending:true).snapshots();
  Future<void> approveAd(String id) => _db.collection('ads').doc(id).update({'status':'approved'});
  Future<void> rejectAd(String id) => _db.collection('ads').doc(id).update({'status':'rejected'});
  Future<void> deleteAd(String id) => _db.collection('ads').doc(id).delete();
  Future<void> setFeatured(String id, bool v) => _db.collection('ads').doc(id).update({'isFeatured': v});
  Future<void> blockUser(String uid) => _db.collection('users').doc(uid).update({'blocked': true});
  Future<void> resolveReport(String id) => _db.collection('reports').doc(id).update({'status':'resolved'});
  // المناطق - 3 فقط: العبور، مدينتي، الرحاب - الإضافة من هنا فقط
  Future<void> addArea(String area) => _db.collection('areas').doc(area).set({'name': area, 'active': true});
  Future<void> removeArea(String area) => _db.collection('areas').doc(area).delete();
}

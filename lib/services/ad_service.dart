
import 'package:cloud_firestore/cloud_firestore.dart';
import '../data/demo_ads.dart';
class AdService {
 late  final _db = FirebaseFirestore.instance;
  Stream<List<Map<String,dynamic>>> adsStream({String? area, String? category, String? search}) {
    Query q = _db.collection('ads').where('status', isEqualTo: 'approved').orderBy('createdAt', descending: true);
    if (area != null) q = q.where('area', isEqualTo: area);
    if (category != null) q = q.where('category', isEqualTo: category);
    return q.snapshots().map((s) => s.docs.map((d) => {'id': d.id, ...d.data() as Map<String,dynamic>}).toList());
  }

getDemoAds() => demoAds;
filterAds({required all, area, type, query} ) => all.where( (a) => (area == null || a.area == area) && (type == null || a.type == type) && (query == null || a.title.contains(query))).toList();
}

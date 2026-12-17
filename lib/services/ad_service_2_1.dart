
import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import '../models/ad_model.dart';
import '../data/demo_ads.dart';

enum SortOption { newest, cheapest, expensive }

class AdService {
  final _db = FirebaseFirestore.instance;
  final _storage = FirebaseStorage.instance;

  // رفع لحد 4 صور - المرحلة 2
  Future<List<String>> uploadImages(String adId, List<File> files) async {
    final urls = <String>[];
    for (var i = 0; i < files.length && i < 4; i++) {
      final ref = _storage.ref().child('ads/$adId/$i.jpg');
      await ref.putFile(files[i]);
      urls.add(await ref.getDownloadURL());
    }
    return urls;
  }

  Future<void> createAd(AdModel ad, List<File> imageFiles) async {
    final doc = _db.collection('ads').doc();
    final urls = await uploadImages(doc.id, imageFiles);
    final withImages = AdModel(id: doc.id, title: ad.title, description: ad.description, type: ad.type, price: ad.price, exchangeFor: ad.exchangeFor, images: urls, category: ad.category, area: ad.area, ownerId: ad.ownerId, ownerName: ad.ownerName, ownerRating: ad.ownerRating, createdAt: DateTime.now());
    await doc.set(withImages.toMap());
  }

  // فلترة + بحث + ترتيب - المرحلة 2
  List<AdModel> filterAds({required List<AdModel> all, String query='', String category='الكل', String area='الكل', AdType? type, SortOption sort=SortOption.newest}) {
    var list = all.where((a) {
      if (category!='الكل' && a.category!=category) return false;
      if (area!='الكل' && a.area!=area) return false;
      if (type!=null && a.type!=type) return false;
      if (query.isNotEmpty && !(a.title.contains(query) || a.description.contains(query))) return false;
      return true;
    }).toList();
    if (sort==SortOption.cheapest) list.sort((a,b)=>(a.price??0).compareTo(b.price??0));
    if (sort==SortOption.expensive) list.sort((a,b)=>(b.price??0).compareTo(a.price??0));
    if (sort==SortOption.newest) list.sort((a,b)=>b.createdAt.compareTo(a.createdAt));
    return list;
  }

  Stream<List<AdModel>> adsStream() => _db.collection('ads').where('status', isEqualTo:'approved').orderBy('createdAt', descending:true).snapshots().map((s)=>s.docs.map((d)=>AdModel.fromMap(d.id, d.data())).toList());

  // للعرض التجريبي قبل ربط Firestore بالكامل
  List<AdModel> getDemoAds() => demoAds;
}

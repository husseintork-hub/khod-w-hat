
enum AdType { sale, exchange }
enum AdStatus { pending, approved, sold, rejected }
class AdModel {
  final String id; final String title; final String description;
  final AdType type; final double? price; final String? exchangeFor;
  final List<String> images; final String category; final String area;
  final String ownerId; final String ownerName; final double ownerRating;
  final bool isFeatured; final AdStatus status; final DateTime createdAt;
  AdModel({required this.id, required this.title, required this.description, required this.type, this.price, this.exchangeFor, required this.images, required this.category, required this.area, required this.ownerId, required this.ownerName, this.ownerRating=0, this.isFeatured=false, this.status=AdStatus.approved, required this.createdAt});
  factory AdModel.fromMap(String id, Map<String,dynamic> m) => AdModel(
    id: id, title: m['title']??'', description: m['description']??'',
    type: m['type']=='exchange'?AdType.exchange:AdType.sale,
    price: (m['price'] as num?)?.toDouble(), exchangeFor: m['exchangeFor'],
    images: List<String>.from(m['images']??[]), category: m['category']??'أخرى', area: m['area']??'',
    ownerId: m['ownerId']??'', ownerName: m['ownerName']??'', ownerRating: (m['ownerRating']??0).toDouble(),
    isFeatured: m['isFeatured']??false, createdAt: DateTime.tryParse(m['createdAt']?.toString()??'')??DateTime.now(),
  );
  Map<String,dynamic> toMap() => {'title':title,'description':description,'type':type==AdType.exchange?'exchange':'sale','price':price,'exchangeFor':exchangeFor,'images':images,'category':category,'area':area,'ownerId':ownerId,'ownerName':ownerName,'ownerRating':ownerRating,'isFeatured':isFeatured,'status':'approved','createdAt':createdAt.toIso8601String()};
  String get priceText => type==AdType.exchange ? 'تبادل: ${exchangeFor??''}' : '${price?.toStringAsFixed(0)??''} جنيه';
}


class AppUser {
  final String uid;
  final String name;
  final String phone;
  final String area;
  final double rating;
  final int ratingsCount;
  final DateTime createdAt;
  AppUser({required this.uid, required this.name, required this.phone, required this.area, this.rating = 0, this.ratingsCount = 0, required this.createdAt});
  factory AppUser.fromMap(String uid, Map<String, dynamic> m) => AppUser(
    uid: uid, name: m['name'] ?? '', phone: m['phone'] ?? '', area: m['area'] ?? '',
    rating: (m['rating'] ?? 0).toDouble(), ratingsCount: m['ratingsCount'] ?? 0,
    createdAt: DateTime.tryParse(m['createdAt']?.toString() ?? '') ?? DateTime.now(),
  );
  Map<String, dynamic> toMap() => {'name': name, 'phone': phone, 'area': area, 'rating': rating, 'ratingsCount': ratingsCount, 'createdAt': createdAt.toIso8601String()};
}

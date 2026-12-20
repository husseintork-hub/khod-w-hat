
enum AdType { sale, exchange }
enum AdStatus { pending, approved, sold, rejected }
class AdModel {
  final String id; final String title; final String description;
  final AdType type; final double? price; final String? exchangeFor;
  final List<String> images; final String category; final String area;
  final String ownerId; final String ownerName; final bool isFeatured; final double ownerRating;
  final AdStatus status; final DateTime createdAt;
  AdModel({required this.id, required this.title, required this.description, required this.type, this.price, this.exchangeFor, required this.images, required this.category, required this.area, required this.ownerId, required this.ownerName, this.isFeatured=false, this.status=AdStatus.pending, required this.createdAt, this.ownerRating = 0});
}

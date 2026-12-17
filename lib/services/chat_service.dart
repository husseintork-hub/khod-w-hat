
import 'package:cloud_firestore/cloud_firestore.dart';
/// شات بين البائع والمشتري - المرحلة 3
class ChatService {
  final _db = FirebaseFirestore.instance;
  String chatId(String a, String b) => a.compareTo(b) < 0 ? '${a}_$b' : '${b}_$a';
  Future<String> createOrGetChat({required String adId, required String adTitle, required String buyerId, required String buyerName, required String sellerId, required String sellerName}) async {
    final id = '${adId}_${chatId(buyerId, sellerId)}';
    await _db.collection('chats').doc(id).set({'adId': adId, 'adTitle': adTitle, 'buyerId': buyerId, 'buyerName': buyerName, 'sellerId': sellerId, 'sellerName': sellerName, 'lastMessage': '', 'updatedAt': FieldValue.serverTimestamp()}, SetOptions(merge: true));
    return id;
  }
  Stream<QuerySnapshot> messages(String chatId) => _db.collection('chats').doc(chatId).collection('messages').orderBy('createdAt').snapshots();
  Future<void> sendMessage({required String chatId, required String senderId, required String text}) async {
    await _db.collection('chats').doc(chatId).collection('messages').add({'senderId': senderId, 'text': text, 'createdAt': FieldValue.serverTimestamp()});
    await _db.collection('chats').doc(chatId).update({'lastMessage': text, 'updatedAt': FieldValue.serverTimestamp()});
  }
  Stream<QuerySnapshot> myChats(String userId) => _db.collection('chats').where(Filter.or(Filter('buyerId', isEqualTo: userId), Filter('sellerId', isEqualTo: userId))).orderBy('updatedAt', descending: true).snapshots();
}

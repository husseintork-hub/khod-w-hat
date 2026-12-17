
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

/// خدمة الدخول برقم الموبايل OTP
/// صاحب الحساب: العميل فقط - لا توجد حسابات باسم المطور
class AuthService {
  final _auth = FirebaseAuth.instance;
  final _db = FirebaseFirestore.instance;
  String? _verificationId;

  Future<void> sendOtp(String phone, void Function(String) onCodeSent, void Function(String) onError) async {
    await _auth.verifyPhoneNumber(
      phoneNumber: phone,
      verificationCompleted: (c) async => await _auth.signInWithCredential(c),
      verificationFailed: (e) => onError(e.message ?? 'خطأ في إرسال الكود'),
      codeSent: (vid, _) { _verificationId = vid; onCodeSent(vid); },
      codeAutoRetrievalTimeout: (vid) => _verificationId = vid,
      timeout: const Duration(seconds: 60),
    );
  }

  Future<User?> verifyOtp(String smsCode) async {
    if (_verificationId == null) return null;
    final cred = PhoneAuthProvider.credential(verificationId: _verificationId!, smsCode: smsCode);
    final res = await _auth.signInWithCredential(cred);
    return res.user;
  }

  Future<void> saveProfile({required String uid, required String name, required String phone, required String area}) async {
    await _db.collection('users').doc(uid).set({
      'name': name, 'phone': phone, 'area': area,
      'rating': 0, 'ratingsCount': 0, 'createdAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  Future<void> signOut() => _auth.signOut();
  Stream<User?> get authState => _auth.authStateChanges();
}

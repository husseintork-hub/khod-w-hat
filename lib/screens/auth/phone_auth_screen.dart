
import 'package:flutter/material.dart';
import '../../services/auth_service.dart';
import '../../config/areas.dart';
class PhoneAuthScreen extends StatefulWidget { const PhoneAuthScreen({super.key}); @override State<PhoneAuthScreen> createState() => _PhoneAuthScreenState(); }
class _PhoneAuthScreenState extends State<PhoneAuthScreen> {
  final _phone = TextEditingController(); final _code = TextEditingController(); final _name = TextEditingController();
  String _area = AreasConfig.launchAreas.first; bool _codeSent = false; final _auth = AuthService();
  @override Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text('خذ وهات')), body: Padding(padding: const EdgeInsets.all(20), child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      const Text('أهلاً بيك في خذ وهات', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
      const Text('بيع وبدّل مع جيرانك في العبور ومدينتي والرحاب'),
      const SizedBox(height: 24),
      TextField(controller: _name, decoration: const InputDecoration(labelText: 'الاسم', border: OutlineInputBorder())),
      const SizedBox(height: 12),
      TextField(controller: _phone, keyboardType: TextInputType.phone, decoration: const InputDecoration(labelText: 'رقم الموبايل  +20', border: OutlineInputBorder())),
      const SizedBox(height: 12),
      DropdownButtonFormField<String>(initialValue: _area, decoration: const InputDecoration(labelText: 'المنطقة', border: OutlineInputBorder()), items: AreasConfig.launchAreas.map((a) => DropdownMenuItem(value: a, child: Text(a))).toList(), onChanged: (v) => setState(() => _area = v!)),
      if (_codeSent) ...[const SizedBox(height: 12), TextField(controller: _code, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'كود OTP', border: OutlineInputBorder()))],
      const SizedBox(height: 20),
      ElevatedButton(onPressed: () async {
        if (!_codeSent) { await _auth.sendOtp(_phone.text.trim(), (_) => setState(() => _codeSent = true), (e) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e)))); }
        else { final u = await _auth.verifyOtp(_code.text.trim()); if (u != null) { await _auth.saveProfile(uid: u.uid, name: _name.text.trim(), phone: _phone.text.trim(), area: _area); } }
      }, child: Text(_codeSent ? 'تأكيد الكود' : 'إرسال كود OTP')),
    ])));
  }
}

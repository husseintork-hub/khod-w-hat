
import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../services/admin_service.dart';
class AdminDashboard extends StatefulWidget { const AdminDashboard({super.key}); @override State<AdminDashboard> createState()=>_AdminDashboardState(); }
class _AdminDashboardState extends State<AdminDashboard> {
  final _admin = AdminService(); final _areaCtrl = TextEditingController();
  final _areas = ['العبور','مدينتي','الرحاب'];
  @override Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('لوحة تحكم المشرف'), backgroundColor: AppColors.navy),
    body: ListView(padding: const EdgeInsets.all(16), children:[
      const Text('إحصائيات', style: TextStyle(fontSize:20, fontWeight: FontWeight.bold, color: AppColors.navy)),
      const SizedBox(height:10),
      Row(children: const [Expanded(child: _StatCard(title:'المستخدمون', value:'128', color: AppColors.green)), SizedBox(width:8), Expanded(child: _StatCard(title:'الإعلانات', value:'342', color: AppColors.navy)), SizedBox(width:8), Expanded(child: _StatCard(title:'بلاغات معلقة', value:'3', color: Colors.red))]),
      const SizedBox(height:20), const Text('إعلانات معلقة - موافقة / رفض', style: TextStyle(fontSize:18, fontWeight: FontWeight.bold, color: AppColors.navy)),
      Card(child: ListTile(title: const Text('كنبة 3 مقاعد - العبور'), subtitle: const Text('أحمد م. • 6500 جنيه'), trailing: Row(mainAxisSize: MainAxisSize.min, children:[ IconButton(icon: const Icon(Icons.check, color: AppColors.green), onPressed: ()=>ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('تمت الموافقة ✅')))), IconButton(icon: const Icon(Icons.close, color: Colors.red), onPressed: ()=>ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('تم الرفض')))) ]))),
      Card(child: ListTile(title: const Text('ثلاجة توشيبا - الرحاب'), subtitle: const Text('محمود ع. • 9200 جنيه'), trailing: Row(mainAxisSize: MainAxisSize.min, children:[ IconButton(icon: const Icon(Icons.check, color: AppColors.green), onPressed: (){}), IconButton(icon: const Icon(Icons.close, color: Colors.red), onPressed: (){}) ]))),
      const SizedBox(height:20), const Text('إعلان مميز ⭐', style: TextStyle(fontSize:18, fontWeight: FontWeight.bold, color: AppColors.navy)),
      SwitchListTile(title: const Text('آيفون 13 - مميز'), value: true, activeColor: AppColors.yellow, onChanged: (_){}),
      const SizedBox(height:20), const Text('المناطق (3 فقط)', style: TextStyle(fontSize:18, fontWeight: FontWeight.bold, color: AppColors.navy)),
      ..._areas.map((a)=> Card(child: ListTile(title: Text(a), trailing: IconButton(icon: const Icon(Icons.delete, color: Colors.red), onPressed: (){})))),
      const SizedBox(height:10),
      Row(children:[ Expanded(child: TextField(controller: _areaCtrl, decoration: const InputDecoration(labelText:'منطقة جديدة', border: OutlineInputBorder()))), const SizedBox(width:8), ElevatedButton(onPressed: (){ if(_areaCtrl.text.trim().isEmpty) return; setState(()=>_areas.add(_areaCtrl.text.trim())); _areaCtrl.clear(); ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('تمت إضافة المنطقة'))); }, child: const Text('إضافة')) ]),
      const SizedBox(height:20), const Text('البلاغات', style: TextStyle(fontSize:18, fontWeight: FontWeight.bold, color: AppColors.navy)),
      const Card(child: ListTile(title: Text('بلاغ: سعر غير حقيقي'), subtitle: Text('على إعلان آيفون 13'), trailing: Icon(Icons.flag, color: Colors.orange))),
    ]));
}
class _StatCard extends StatelessWidget { final String title; final String value; final Color color; const _StatCard({required this.title, required this.value, required this.color}); @override Widget build(BuildContext context)=> Container(padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(14)), child: Column(children:[ Text(value, style: const TextStyle(fontSize:22, fontWeight: FontWeight.bold, color: Colors.white)), Text(title, style: const TextStyle(color: Colors.white)) ])); }

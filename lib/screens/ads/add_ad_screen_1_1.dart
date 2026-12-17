
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../config/areas.dart';
import '../../models/ad_model.dart';
import '../../services/ad_service.dart';
import '../../theme/app_theme.dart';

class AddAdScreen extends StatefulWidget { const AddAdScreen({super.key}); @override State<AddAdScreen> createState() => _AddAdScreenState(); }
class _AddAdScreenState extends State<AddAdScreen> {
  AdType _type=AdType.sale; final _title=TextEditingController(); final _desc=TextEditingController(); final _price=TextEditingController(); final _exchange=TextEditingController();
  String _category='أثاث'; String _area=AreasConfig.launchAreas.first; List<XFile> _images=[]; bool _loading=false;
  Future<void> _pick() async { if(_images.length>=4){ ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('أقصى عدد 4 صور'))); return; } final p=await ImagePicker().pickMultiImage(); if(p.isNotEmpty) setState(()=>_images=[..._images, ...p].take(4).toList()); }
  @override Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('أضف إعلان')),
    body: SingleChildScrollView(padding: const EdgeInsets.all(16), child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      SegmentedButton<AdType>(segments: const [ButtonSegment(value: AdType.sale, label: Text('بيع')), ButtonSegment(value: AdType.exchange, label: Text('تبادل'))], selected: {_type}, onSelectionChanged: (s)=>setState(()=>_type=s.first)),
      const SizedBox(height:12),
      TextField(controller: _title, decoration: const InputDecoration(labelText:'عنوان الإعلان', border: OutlineInputBorder())),
      const SizedBox(height:12),
      if(_type==AdType.sale) TextField(controller: _price, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText:'السعر بالجنيه', border: OutlineInputBorder())) else TextField(controller: _exchange, decoration: const InputDecoration(labelText:'عايز تبدل بإيه؟', border: OutlineInputBorder())),
      const SizedBox(height:12),
      Row(children:[Expanded(child: DropdownButtonFormField<String>(value:_category, decoration: const InputDecoration(labelText:'القسم', border: OutlineInputBorder()), items: AreasConfig.categories.where((c)=>c!='الكل').map((c)=>DropdownMenuItem(value:c, child:Text(c))).toList(), onChanged:(v)=>setState(()=>_category=v!))), const SizedBox(width:8), Expanded(child: DropdownButtonFormField<String>(value:_area, decoration: const InputDecoration(labelText:'المنطقة', border: OutlineInputBorder()), items: AreasConfig.launchAreas.map((a)=>DropdownMenuItem(value:a, child:Text(a))).toList(), onChanged:(v)=>setState(()=>_area=v!)))]),
      const SizedBox(height:12),
      const Text('الصور (لحد 4)', style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.navy)),
      const SizedBox(height:8),
      Row(children: List.generate(4, (i)=> Expanded(child: Padding(padding: const EdgeInsets.all(4), child: GestureDetector(onTap: _pick, child: Container(height:80, decoration: BoxDecoration(border: Border.all(color: AppColors.green), borderRadius: BorderRadius.circular(12), color: Colors.white), child: i<_images.length ? ClipRRect(borderRadius: BorderRadius.circular(12), child: Image.file(File(_images[i].path), fit: BoxFit.cover)) : const Icon(Icons.add_a_photo, color: AppColors.green))))))),
      const SizedBox(height:12),
      TextField(controller: _desc, maxLines: 3, decoration: const InputDecoration(labelText:'وصف الإعلان', border: OutlineInputBorder())),
      const SizedBox(height:20),
      ElevatedButton(onPressed: _loading?null:() async { if(_title.text.isEmpty){ ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('اكتب عنوان الإعلان'))); return; } setState(()=>_loading=true); await Future.delayed(const Duration(seconds:1)); if(!mounted) return; setState(()=>_loading=false); ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('تم نشر إعلانك ✅'))); Navigator.pop(context); }, child: Text(_loading?'جارٍ النشر...':'انشر الإعلان')),
      const SizedBox(height:8), const Center(child: Text('النشر في أقل من دقيقة', style: TextStyle(color: Colors.grey))),
    ])));
}

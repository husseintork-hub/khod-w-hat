
import 'package:flutter/material.dart';
import '../../models/ad_model.dart';
import '../../theme/app_theme.dart';
class AdDetailsScreen extends StatelessWidget { final AdModel ad; const AdDetailsScreen({super.key, required this.ad});
  @override Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: Text(ad.title), actions: [IconButton(icon: const Icon(Icons.share), onPressed: (){}), IconButton(icon: const Icon(Icons.flag), onPressed: ()=>ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('تم إرسال البلاغ، شكراً'))))]),
    body: SingleChildScrollView(padding: const EdgeInsets.all(16), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Container(height:220, width: double.infinity, decoration: BoxDecoration(color: AppColors.green.withValues(alpha:0.12), borderRadius: BorderRadius.circular(16)), child: Icon(AdModelTypeHelper.icon(ad), size:80, color: AppColors.green)),
      const SizedBox(height:12),
      Row(children:[Container(padding: const EdgeInsets.symmetric(horizontal:10, vertical:4), decoration: BoxDecoration(color: AppColors.yellow, borderRadius: BorderRadius.circular(20)), child: Text(ad.type==AdType.exchange?'تبادل':'بيع', style: const TextStyle(color: AppColors.navy, fontWeight: FontWeight.bold))), const SizedBox(width:8), Chip(label: Text(ad.area)), Chip(label: Text(ad.category))]),
      const SizedBox(height:12), Text(ad.price?.toString() ?? '', style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: AppColors.green)),
      const SizedBox(height:8), Text(ad.description, style: const TextStyle(fontSize:16)),
      const SizedBox(height:16),
      Card(child: ListTile(leading: const CircleAvatar(backgroundColor: AppColors.navy, child: Icon(Icons.person, color: Colors.white)), title: Text(ad.ownerName), subtitle: Text('⭐ ${ad.ownerRating} • ${ad.area}'))),
      const SizedBox(height:16),
      Row(children:[Expanded(child: ElevatedButton.icon(icon: const Icon(Icons.chat), label: const Text('شات'), onPressed: (){})), const SizedBox(width:8), Expanded(child: OutlinedButton.icon(icon: const Icon(Icons.favorite_border), label: const Text('مفضلة'), onPressed: (){}))]),
      const SizedBox(height:8), SizedBox(width: double.infinity, child: OutlinedButton.icon(icon: const Icon(Icons.share), label: const Text('مشاركة واتساب'), onPressed: (){})),
    ])));
}
class AdModelTypeHelper { static IconData icon(AdModel a)=> a.type==AdType.exchange?Icons.swap_horiz:Icons.shopping_bag; }

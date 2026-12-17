
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../theme/app_theme.dart';
import '../../services/theme_service.dart';
import 'rating_dialog.dart';
class ProfileScreen extends StatelessWidget { const ProfileScreen({super.key});
  @override Widget build(BuildContext context) {
    final theme = context.watch<ThemeService>();
    return Scaffold(appBar: AppBar(title: const Text('حسابي')), body: ListView(padding: const EdgeInsets.all(16), children:[
      const CircleAvatar(radius: 40, backgroundColor: AppColors.navy, child: Icon(Icons.person, size:40, color: Colors.white)),
      const SizedBox(height:10), const Center(child: Text('حسين', style: TextStyle(fontSize:22, fontWeight: FontWeight.bold, color: AppColors.navy))),
      const Center(child: Text('مدينتي • ⭐ 4.8 (12 تقييم)')),
      const SizedBox(height:20),
      SwitchListTile(title: const Text('الوضع الليلي (دارك مود)'), value: theme.isDark, activeColor: AppColors.green, onChanged: (_)=>theme.toggle()),
      ListTile(leading: const Icon(Icons.list, color: AppColors.green), title: const Text('إعلاناتي'), trailing: const Icon(Icons.arrow_forward_ios, size:16)),
      ListTile(leading: const Icon(Icons.favorite, color: Colors.red), title: const Text('مفضلتي'), trailing: const Icon(Icons.arrow_forward_ios, size:16)),
      ListTile(leading: const Icon(Icons.star, color: AppColors.yellow), title: const Text('قيّم بائع'), onTap: () async { final r = await showDialog(context: context, builder: (_)=>const RatingDialog(userName:'أحمد م.')); if(r!=null && context.mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('شكراً! قيّمت بـ ${r['stars']} نجوم'))); }),
      ListTile(leading: const Icon(Icons.location_on, color: AppColors.green), title: const Text('المنطقة: مدينتي')),
      ListTile(leading: const Icon(Icons.logout, color: Colors.red), title: const Text('تسجيل خروج')),
    ]));
  }
}


import 'package:flutter/material.dart';
import '../../config/areas.dart';
import '../../models/ad_model.dart';
import '../../services/ad_service.dart';
import '../../services/voice_search_service.dart';
import '../../theme/app_theme.dart';
import '../ads/ad_details_screen.dart';

class HomeScreen extends StatefulWidget { const HomeScreen({super.key}); @override State<HomeScreen> createState() => _HomeScreenState(); }
class _HomeScreenState extends State<HomeScreen> {
  final _search = TextEditingController();
  String _category='الكل'; String _area='الكل'; AdType? _type; SortOption _sort=SortOption.newest;
  final _adService = AdService(); final _voice = VoiceSearchService();
  bool _favOnly=false; final Set<String> _favs={};

  @override Widget build(BuildContext context) {
    final all = _adService.getDemoAds();
    final filtered = _adService.filterAds(all: all, query: _search.text, category: _category, area: _area, type: _type, sort: _sort);
    final featured = filtered.where((a)=>a.isFeatured).toList();
    return Scaffold(appBar: AppBar(title: const Text('خذ وهات'), actions: [IconButton(icon: const Icon(Icons.dark_mode), onPressed: (){})]),
      body: Column(children: [
        Padding(padding: const EdgeInsets.all(12), child: TextField(controller: _search, onChanged: (_)=>setState((){}), decoration: InputDecoration(hintText: 'دوّر على أي حاجة...', prefixIcon: const Icon(Icons.search), suffixIcon: IconButton(icon: const Icon(Icons.mic, color: AppColors.green), onPressed: () async { await _voice.init(); final t = await _voice.listenOnce(); if(t.isNotEmpty){ _search.text=t; setState((){}); } }), border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)), filled: true, fillColor: Colors.white))),
        SingleChildScrollView(scrollDirection: Axis.horizontal, child: Row(children: AreasConfig.categories.map((c)=>Padding(padding: const EdgeInsets.symmetric(horizontal:4), child: ChoiceChip(label: Text(c), selected: _category==c, selectedColor: AppColors.green, labelStyle: TextStyle(color: _category==c?Colors.white:AppColors.navy), onSelected: (_)=>setState(()=>_category=c)))).toList())),
        Padding(padding: const EdgeInsets.all(12), child: Row(children: [
          Expanded(child: DropdownButtonFormField<String>(value: _area, decoration: const InputDecoration(labelText:'المنطقة', border: OutlineInputBorder()), items: ['الكل', ...AreasConfig.launchAreas].map((a)=>DropdownMenuItem(value:a, child:Text(a))).toList(), onChanged:(v)=>setState(()=>_area=v!))),
          const SizedBox(width:8),
          Expanded(child: DropdownButtonFormField<SortOption>(value: _sort, decoration: const InputDecoration(labelText:'ترتيب', border: OutlineInputBorder()), items: const [DropdownMenuItem(value: SortOption.newest, child:Text('الأحدث')), DropdownMenuItem(value: SortOption.cheapest, child:Text('الأرخص')), DropdownMenuItem(value: SortOption.expensive, child:Text('الأغلى'))], onChanged:(v)=>setState(()=>_sort=v!))),
        ])),
        Row(mainAxisAlignment: MainAxisAlignment.center, children: [FilterChip(label: const Text('بيع'), selected: _type==AdType.sale, onSelected: (_)=>setState(()=>_type=_type==AdType.sale?null:AdType.sale)), const SizedBox(width:8), FilterChip(label: const Text('تبادل'), selected: _type==AdType.exchange, onSelected: (_)=>setState(()=>_type=_type==AdType.exchange?null:AdType.exchange))]),
        if(featured.isNotEmpty) Container(width: double.infinity, padding: const EdgeInsets.all(10), color: AppColors.yellow.withOpacity(0.25), child: const Text('⭐ إعلانات مميزة', style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.navy))),
        Expanded(child: ListView.builder(itemCount: filtered.length, itemBuilder: (c,i){ final ad=filtered[i]; return Card(margin: const EdgeInsets.symmetric(horizontal:12, vertical:6), child: ListTile(leading: Container(width:56,height:56,decoration: BoxDecoration(color: AppColors.green.withOpacity(0.12), borderRadius: BorderRadius.circular(10)), child: Icon(ad.type==AdType.exchange?Icons.swap_horiz:Icons.shopping_bag, color: AppColors.green)), title: Text(ad.title, style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.navy)), subtitle: Text('${ad.priceText} • ${ad.area} • ${ad.category}'), trailing: IconButton(icon: Icon(_favs.contains(ad.id)?Icons.favorite:Icons.favorite_border, color: _favs.contains(ad.id)?Colors.red:AppColors.navy), onPressed: ()=>setState(()=>_favs.contains(ad.id)?_favs.remove(ad.id):_favs.add(ad.id))), onTap: ()=>Navigator.push(context, MaterialPageRoute(builder: (_)=>AdDetailsScreen(ad: ad))))); })),
      ]));
  }
}

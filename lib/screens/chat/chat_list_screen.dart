
import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import 'chat_screen.dart';
class ChatListScreen extends StatelessWidget { const ChatListScreen({super.key});
  @override Widget build(BuildContext context) {
    final chats = [ {'name':'أحمد م.','ad':'كنبة 3 مقاعد','last':'تمام، ممكن أشوفها بكرة؟','area':'العبور'}, {'name':'سارة خ.','ad':'آيفون 13','last':'السعر نهائي؟','area':'مدينتي'}, {'name':'محمود ع.','ad':'ثلاجة توشيبا','last':'لسه موجودة؟','area':'الرحاب'} ];
    return Scaffold(appBar: AppBar(title: const Text('الرسائل')), body: ListView.builder(itemCount: chats.length, itemBuilder: (c,i){ final ch=chats[i]; return Card(margin: const EdgeInsets.symmetric(horizontal:12, vertical:6), child: ListTile(leading: const CircleAvatar(backgroundColor: AppColors.navy, child: Icon(Icons.person, color: Colors.white)), title: Text(ch['name']!), subtitle: Text('${ch['ad']} • ${ch['last']}'), trailing: Chip(label: Text(ch['area']!)), onTap: ()=>Navigator.push(context, MaterialPageRoute(builder: (_)=>ChatScreen(chatId: 'demo_$i', title: ch['ad']!, otherName: ch['name']!))))); }));
  }
}

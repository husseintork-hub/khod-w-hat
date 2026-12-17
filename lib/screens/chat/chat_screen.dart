
import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
class ChatScreen extends StatefulWidget { final String chatId; final String title; final String otherName; const ChatScreen({super.key, required this.chatId, required this.title, required this.otherName});
  @override State<ChatScreen> createState() => _ChatScreenState(); }
class _ChatScreenState extends State<ChatScreen> {
  final _ctrl = TextEditingController();
  final _msgs = [ {'text':'السلام عليكم، الإعلان لسه موجود؟','me':false}, {'text':'أهلاً، أيوه موجود','me':true}, {'text':'ممكن أشوفه بكرة؟','me':false} ];
  @override Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: Column(crossAxisAlignment: CrossAxisAlignment.start, children:[Text(widget.otherName), Text(widget.title, style: const TextStyle(fontSize:12, color: Colors.white70))])),
    body: Column(children:[ Expanded(child: ListView.builder(itemCount: _msgs.length, itemBuilder: (c,i){ final m=_msgs[i]; final me=m['me'] as bool; return Align(alignment: me?Alignment.centerLeft:Alignment.centerRight, child: Container(margin: const EdgeInsets.all(8), padding: const EdgeInsets.symmetric(horizontal:14, vertical:10), decoration: BoxDecoration(color: me?AppColors.green:AppColors.yellow, borderRadius: BorderRadius.circular(16)), child: Text(m['text'] as String, style: TextStyle(color: me?Colors.white:AppColors.navy)))); })),
      Padding(padding: const EdgeInsets.all(10), child: Row(children:[ Expanded(child: TextField(controller: _ctrl, decoration: InputDecoration(hintText:'اكتب رسالتك...', border: OutlineInputBorder(borderRadius: BorderRadius.circular(24))))), const SizedBox(width:8), FloatingActionButton(backgroundColor: AppColors.green, onPressed: (){ if(_ctrl.text.trim().isEmpty) return; setState(()=>_msgs.add({'text':_ctrl.text.trim(),'me':true})); _ctrl.clear(); }, child: const Icon(Icons.send, color: Colors.white)) ])) ]));
}


import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
/// تقييم 1 لـ 5 نجوم + تعليق - المرحلة 3
class RatingDialog extends StatefulWidget { final String userName; const RatingDialog({super.key, required this.userName});
  @override State<RatingDialog> createState() => _RatingDialogState(); }
class _RatingDialogState extends State<RatingDialog> {
  int _stars=5; final _comment=TextEditingController();
  @override Widget build(BuildContext context) => AlertDialog(title: Text('قيّم ${widget.userName}'), content: Column(mainAxisSize: MainAxisSize.min, children:[ Row(mainAxisAlignment: MainAxisAlignment.center, children: List.generate(5, (i)=> IconButton(icon: Icon(i<_stars?Icons.star:Icons.star_border, color: AppColors.yellow, size:36), onPressed: ()=>setState(()=>_stars=i+1)))), const SizedBox(height:8), TextField(controller: _comment, decoration: const InputDecoration(labelText:'تعليق (اختياري)', border: OutlineInputBorder())) ]),
    actions:[ TextButton(onPressed: ()=>Navigator.pop(context), child: const Text('إلغاء')), ElevatedButton(onPressed: ()=>Navigator.pop(context, {'stars':_stars,'comment':_comment.text}), child: const Text('إرسال التقييم')) ]);
}

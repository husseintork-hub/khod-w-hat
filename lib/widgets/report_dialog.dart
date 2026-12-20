
import 'package:flutter/material.dart';
/// بلاغ - المرحلة 3
class ReportDialog extends StatefulWidget { const ReportDialog({super.key}); @override State<ReportDialog> createState()=>_ReportDialogState(); }
class _ReportDialogState extends State<ReportDialog> {
  String _reason='إعلان وهمي'; final reasons=['إعلان وهمي','سعر غير حقيقي','محتوى غير لائق','نصب / احتيال','أخرى'];
  @override Widget build(BuildContext context)=>AlertDialog(title: const Text('بلاغ عن الإعلان'), content: DropdownButtonFormField<String>(initialValue:_reason, items: reasons.map((r)=>DropdownMenuItem(value:r, child:Text(r))).toList(), onChanged:(v)=>setState(()=>_reason=v!)), actions:[TextButton(onPressed:()=>Navigator.pop(context), child: const Text('إلغاء')), ElevatedButton(onPressed:()=>Navigator.pop(context,_reason), child: const Text('إرسال البلاغ'))]);
}


import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
/// مشاركة واتساب + مشاركة عامة - المرحلة 3
class ShareService {
  static Future<void> shareAd({required String title, required String priceText}) async {
    await Share.share('شوف الإعلان ده على خذ وهات: $title - $priceText');
  }
  static Future<void> shareToWhatsApp({required String title, required String priceText}) async {
    final text = Uri.encodeComponent('شوف الإعلان ده على خذ وهات: $title - $priceText');
    final url = Uri.parse('https://wa.me/?text=$text');
    if (await canLaunchUrl(url)) await launchUrl(url, mode: LaunchMode.externalApplication);
  }
}


import 'package:speech_to_text/speech_to_text.dart';
/// بحث صوتي - المرحلة 2
class VoiceSearchService {
  final _stt = SpeechToText();
  Future<bool> init() => _stt.initialize(localeId: 'ar_EG');
  Future<String> listenOnce() async {
    String result = '';
    await _stt.listen(localeId: 'ar_EG', onResult: (r) => result = r.recognizedWords);
    await Future.delayed(const Duration(seconds: 4));
    await _stt.stop();
    return result;
  }
}

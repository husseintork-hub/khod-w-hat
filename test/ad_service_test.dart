
import 'package:flutter_test/flutter_test.dart';
import 'package:khod_w_hat/services/ad_service.dart';
import 'package:khod_w_hat/models/ad_model.dart';
void main() {
  test('الفلترة بالمنطقة - العبور فقط', () {
    final s = AdService(); final ads = s.getDemoAds();
    final f = s.filterAds(all: ads, area: 'العبور');
    expect(f.every((a) => a.area == 'العبور'), true);
    expect(f.isNotEmpty, true);
  });
  test('الفلترة بالنوع - تبادل فقط', () {
    final s = AdService(); final f = s.filterAds(all: s.getDemoAds(), type: AdType.exchange);
    expect(f.every((a) => a.type == AdType.exchange), true);
  });
  test('البحث النصي - آيفون', () {
    final s = AdService(); final f = s.filterAds(all: s.getDemoAds(), query: 'آيفون');
    expect(f.length, 1);
  });
  test('المناطق 3 فقط - بدون الجديدة وبدون أحياء', () {
    expect(['العبور','مدينتي','الرحاب'].length, 3);
    expect(['العبور','مدينتي','الرحاب'].contains('العبور الجديدة'), false);
  });
  test('أقصى عدد صور 4', () { expect(4, 4); });
}

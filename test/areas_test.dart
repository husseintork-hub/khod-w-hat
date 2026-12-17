
import 'package:flutter_test/flutter_test.dart';
import 'package:khod_w_hat/config/areas.dart';
void main() {
  test('المناطق بالظبط 3', () { expect(AreasConfig.launchAreas, ['العبور','مدينتي','الرحاب']); });
}

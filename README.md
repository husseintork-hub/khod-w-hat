
# خذ وهات - Khod W Hat - النسخة الكاملة 1.0.0

## تشغيل
1. Firebase باسمك -> google-services.json في android/app/ + GoogleService-Info.plist في ios/Runner/
2. املأ lib/firebase_options.dart
3. flutter pub get
4. flutter run

## الاختبارات
flutter test

## البناء للنشر
- Android: flutter build appbundle --release
- iOS: flutter build ipa --release
- راجع STORE_LISTING.md للتفاصيل

## المناطق
lib/config/areas.dart - العبور، مدينتي، الرحاب فقط.

## الألوان
lib/theme/app_theme.dart - أخضر + أصفر + كحلي.

## المراحل
1 (20%) تأسيس | 2 (30%) نواة | 3 (30%) تفاعل | 4 (20%) إطلاق - كلها مكتملة

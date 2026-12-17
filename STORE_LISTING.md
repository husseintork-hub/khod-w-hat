
# تجهيز المتاجر - المرحلة 4 - خذ وهات

## Google Play - حسابك أنت فقط
1. أنشئ حساب Google Play Developer باسمك (25 دولار مرة واحدة)
2. Application ID: com.khodwhat.app
3. أنشئ Keystore باسمك: keytool -genkey -v -keystore khodwhat-release.keystore -alias khodwhat -keyalg RSA -keysize 2048 -validity 10000
4. لا ترسل الـ keystore لأي شخص - احتفظ بنسخة آمنة
5. ارفع AAB: flutter build appbundle --release

## App Store - حسابك أنت فقط
1. حساب Apple Developer باسمك
2. Bundle ID: com.khodwhat.app
3. ارفع من Xcode: flutter build ipa --release

## بيانات المتجر الجاهزة
- اسم التطبيق: خذ وهات - Khod W Hat
- الوصف القصير: بيع وبدّل أغراضك المستعملة مع جيرانك في العبور ومدينتي والرحاب
- الوصف الكامل: تطبيق خذ وهات يوصلك بجيرانك... بيع أو تبادل في أقل من دقيقة، شات داخل التطبيق، تقييم للبائعين، ومناطق: العبور، مدينتي، الرحاب فقط في الإطلاق.
- التصنيف: تسوق / Shopping
- الكلمات المفتاحية: مستعمل، تبديل، جيران، العبور، مدينتي، الرحاب، بيع
- سياسة الخصوصية: يجب رفع صفحة سياسة خصوصية على موقعك قبل النشر - Firebase Auth + Firestore + Storage
- الأعمار: 12+ (محتوى من المستخدمين)
- لقطات الشاشة المطلوبة: 5 صور - الرئيسية، إضافة إعلان، التفاصيل، الشات، حسابي - خذها من الديمو

## قبل النشر - Checklist
- [ ] Firebase باسمك
- [ ] google-services.json + GoogleService-Info.plist من حسابك
- [ ] firebase_options.dart بالقيم الصحيحة
- [ ] OTP شغال على رقم حقيقي
- [ ] اختبار على جهاز أندرويد حقيقي
- [ ] سياسة الخصوصية
- [ ] أيقونة التطبيق 512x512 + صورة مميزة 1024x500

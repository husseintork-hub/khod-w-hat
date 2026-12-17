
import '../models/ad_model.dart';
// بيانات تجريبية للعرض - تُستبدل ببيانات Firestore في الإنتاج
final demoAds = [
  AdModel(id:'1', title:'كنبة 3 مقاعد بحالة ممتازة', description:'كنبة استعمال خفيف، قماش قابل للغسيل، من بيت بدون أطفال.', type: AdType.sale, price: 6500, images: [], category:'أثاث', area:'العبور', ownerId:'u1', ownerName:'أحمد م.', ownerRating:4.8, isFeatured:true, createdAt: DateTime.now()),
  AdModel(id:'2', title:'آيفون 13 - 128 جيجا', description:'بطارية 89%، معاه العلبة والشاحن الأصلي.', type: AdType.sale, price: 18500, images: [], category:'إلكترونيات', area:'مدينتي', ownerId:'u2', ownerName:'سارة خ.', ownerRating:4.9, isFeatured:true, createdAt: DateTime.now()),
  AdModel(id:'3', title:'ثلاجة توشيبا 14 قدم', description:'شغالة تمام، بدون أي أعطال، البيع للنقل.', type: AdType.sale, price: 9200, images: [], category:'أجهزة منزلية', area:'الرحاب', ownerId:'u3', ownerName:'محمود ع.', ownerRating:4.5, createdAt: DateTime.now()),
  AdModel(id:'4', title:'عجلة أطفال - للتبديل', description:'عجلة مقاس 20، عايز أبدلها بعجلة أكبر أو سكوتر.', type: AdType.exchange, exchangeFor:'سكوتر أطفال', images: [], category:'ألعاب أطفال', area:'مدينتي', ownerId:'u4', ownerName:'منى س.', ownerRating:4.7, createdAt: DateTime.now()),
  AdModel(id:'5', title:'مكتب خشب زان', description:'مكتب عملي للمذاكرة، فيه درجين.', type: AdType.sale, price: 2100, images: [], category:'أثاث', area:'العبور', ownerId:'u5', ownerName:'كريم ا.', ownerRating:4.6, createdAt: DateTime.now()),
  AdModel(id:'6', title:'بلايستيشن 4 + دراعين', description:'معاه 5 ألعاب أصلية، استعمال منزلي فقط.', type: AdType.sale, price: 11500, images: [], category:'إلكترونيات', area:'الرحاب', ownerId:'u6', ownerName:'يوسف ح.', ownerRating:5.0, createdAt: DateTime.now()),
];

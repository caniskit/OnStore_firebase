/// Veritabanındaki görsel dosya adlarının herkese açık CDN karşılıkları.
/// Lisans ve kaynak bilgisi README'deki "Ürün görselleri" bölümünde.
const _dummyJson = 'https://cdn.dummyjson.com/product-images';
const _commons = 'https://thumb.wikimedia.org/wikipedia/commons/thumb';

const Map<String, String> cdnProductImages = {
  'ps4_controller_white':
      '$_commons/5/59/DualShock_4.jpg/500px-DualShock_4.jpg',
  'ps4_controller_purple':
      '$_commons/5/59/DualShock_4.jpg/500px-DualShock_4.jpg',
  'ps4_console_white':
      '$_commons/8/8c/PS4-Console-wDS4.png/500px-PS4-Console-wDS4.png',
  'LG733B01':
      '$_dummyJson/mobile-accessories/apple-airpods-max-silver/thumbnail.webp',
  'glap': '$_commons/c/c4/Gfp-cycling-gloves.jpg/500px-Gfp-cycling-gloves.jpg',
  'nike_white_01':
      '$_commons/f/f1/Broek_van_wit_keperkatoen%2C_objectnr_72797.JPG/500px-Broek_van_wit_keperkatoen%2C_objectnr_72797.JPG',
  'nike_air_sneakers_bl_058784':
      '$_dummyJson/mens-shoes/nike-air-jordan-1-red-and-black/thumbnail.webp',
  'nike_pink_rain_coat_regular_055458':
      '$_commons/d/d9/Raincoat_MET_1986.123_F.jpg/500px-Raincoat_MET_1986.123_F.jpg',
  'inci_crystal_high_lift_shoe_015544':
      '$_dummyJson/womens-shoes/red-shoes/thumbnail.webp',
  'prada_exclusive_05547':
      '$_dummyJson/womens-shoes/calvin-klein-heel-shoes/thumbnail.webp',
  'tanca_shine_9752854':
      '$_dummyJson/womens-shoes/golden-shoes-woman/thumbnail.webp',
  'hm_blue_short_regular_skirt_0158836':
      '$_dummyJson/tops/blue-frock/thumbnail.webp',
};

/// `products/.../ad_01.png` gibi bir değer için CDN adresi; yoksa `null`.
/// Sondaki sıra numarası (`_1`, `_01`) eşleşmede dikkate alınmaz.
String? cdnUrlFor(String source) {
  final name = source.split('/').last;
  return cdnProductImages[
      name.replaceFirst(RegExp(r'(_\d{1,2})?\.\w+$'), '')];
}

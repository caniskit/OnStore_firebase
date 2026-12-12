import 'package:flutter/material.dart';
import 'package:onstore/shared/components/product_image_cdn.dart';

/// Ürün görseli: `http(s)` adresleri ve CDN karşılığı olan dosya adları
/// internetten, diğer değerler `assets/products/` içinden yüklenir.
/// Görsel bulunamazsa yer tutucu gösterilir.
class ProductImage extends StatelessWidget {
  const ProductImage(this.source, {Key? key}) : super(key: key);

  final String? source;

  static const assetFolder = 'assets/products/';

  @override
  Widget build(BuildContext context) {
    final value = source?.trim() ?? '';
    if (value.isEmpty) return _placeholder();

    Widget onError(BuildContext context, Object error, StackTrace? stack) {
      debugPrint('Ürün görseli yüklenemedi: $value');
      return _placeholder();
    }

    final url = value.startsWith('http://') || value.startsWith('https://')
        ? value
        : cdnUrlFor(value);
    if (url != null) {
      // Wikimedia, istemcinin kendini tanıtmasını istiyor.
      return Image.network(url,
          headers: const {'User-Agent': 'OnStoreDemo/1.0'},
          fit: BoxFit.scaleDown,
          errorBuilder: onError);
    }
    return Image.asset('$assetFolder${value.split('/').last}',
        fit: BoxFit.scaleDown, errorBuilder: onError);
  }

  Widget _placeholder() => const Center(
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Icon(Icons.image_not_supported_outlined,
              size: 40, color: Color(0xFFACACAC)),
        ),
      );
}

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:onstore/shared/components/product_image.dart';
import 'package:onstore/shared/components/product_image_cdn.dart';

Future<void> pump(WidgetTester tester, String? source) async {
  await tester.pumpWidget(MaterialApp(home: ProductImage(source)));
  await tester.pumpAndSettle();
}

void main() {
  final placeholder = find.byIcon(Icons.image_not_supported_outlined);

  test('maps database file names to CDN images, ignoring the number', () {
    final first = cdnUrlFor('products/fashion/men/pants/nike_white_01_01.png');
    expect(first, startsWith('https://'));
    expect(cdnUrlFor('nike_white_01_02.png'), first);
    expect(cdnUrlFor('products/x/prada_exclusive_05547_01.png'),
        cdnProductImages['prada_exclusive_05547']);
    expect(cdnUrlFor('missing.png'), isNull);
  });

  testWidgets('shows placeholder when there is no image', (tester) async {
    await pump(tester, null);
    expect(placeholder, findsOneWidget);
  });

  testWidgets('shows placeholder when the asset is missing', (tester) async {
    await pump(tester, 'missing.png');
    await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 100)));
    await tester.pumpAndSettle();
    expect(placeholder, findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}

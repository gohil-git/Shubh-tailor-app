import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:shubh_tailor/app.dart';
import 'package:shubh_tailor/providers/cart_provider.dart';
import 'package:shubh_tailor/providers/product_provider.dart';
import 'package:shubh_tailor/providers/wishlist_provider.dart';

void main() {
  testWidgets('App boots and shows the home header', (tester) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => ProductProvider()),
          ChangeNotifierProvider(create: (_) => CartProvider()),
          ChangeNotifierProvider(create: (_) => WishlistProvider()),
        ],
        child: const ShubhTailorApp(),
      ),
    );
    await tester.pump();

    expect(find.text('Shubh Tailor'), findsWidgets);
    expect(find.text('Shop by Category'), findsOneWidget);
  });
}

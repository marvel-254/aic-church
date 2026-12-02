import 'package:flutter_test/flutter_test.dart';

import 'package:aic_church/main.dart';

void main() {
  testWidgets('shows the AIC Church welcome screen', (tester) async {
    await tester.pumpWidget(const AicChurchApp());

    expect(find.text('AIC Church'), findsOneWidget);
    expect(find.text('Your church community, in one place.'), findsOneWidget);
    expect(find.text('The Android app is taking shape.'), findsOneWidget);
  });
}

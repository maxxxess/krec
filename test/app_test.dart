import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:krec/main.dart';

const _fonts = {
  'AfacadFlux': ['AfacadFlux-SemiBold', 'AfacadFlux-Bold'],
  'RadioCanadaBig': ['RadioCanadaBig-Regular', 'RadioCanadaBig-SemiBold', 'RadioCanadaBig-Bold'],
  'RedHatMono': ['RedHatMono-Medium'],
  'NotoSansBengali': ['NotoSansBengali-Regular', 'NotoSansBengali-Bold'],
};

const _routes = ['/', '/courses', '/courses/ict-ai-mentor', '/about', '/login', '/portal'];
const _widths = [320.0, 390.0, 640.0, 767.0, 768.0, 834.0, 1023.0, 1024.0, 1280.0, 1440.0, 1920.0];

/// Opens every page at every important width. A RenderFlex overflow fails the test.
void main() {
  setUpAll(() async {
    // Without the real fonts the test text is much wider and overflows falsely.
    for (final font in _fonts.entries) {
      final loader = FontLoader(font.key);
      for (final file in font.value) {
        loader.addFont(rootBundle.load('assets/fonts/$file.ttf'));
      }
      await loader.load();
    }
  });

  for (final width in _widths) {
    for (final route in _routes) {
      testWidgets('$route has no layout error at ${width.toInt()}px', (tester) async {
        tester.view.devicePixelRatio = 1;
        tester.view.physicalSize = Size(width, 1000);
        addTearDown(tester.view.reset);
        addTearDown(Get.reset);

        await tester.pumpWidget(const KrecApp());
        await tester.pumpAndSettle();
        if (route != '/') {
          Get.toNamed(route);
          await tester.pumpAndSettle();
        }

        expect(tester.takeException(), isNull);
      });
    }
  }
}

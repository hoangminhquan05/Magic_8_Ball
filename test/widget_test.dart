import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:magic_8_ball/main.dart';

String ballAsset(WidgetTester tester) {
  final image = tester.widget<Image>(find.byKey(const ValueKey('ball')));
  return (image.image as AssetImage).assetName;
}

void main() {
  testWidgets('Ban đầu chỉ hiển thị quả cầu số 1, không có nút hay chữ',
      (tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Hỏi điều gì đi'), findsOneWidget);
    expect(ballAsset(tester), 'assets/ball1.png');
    expect(find.byType(ElevatedButton), findsNothing);
    // Chỉ có một dòng chữ là tiêu đề AppBar.
    expect(find.byType(Text), findsOneWidget);
  });

  testWidgets('Chạm vào quả cầu luôn cho ra ảnh hợp lệ 1..5', (tester) async {
    await tester.pumpWidget(const MyApp());
    final valid = {for (var i = 1; i <= kBallCount; i++) 'assets/ball$i.png'};
    final seen = <String>{};

    for (var i = 0; i < 50; i++) {
      await tester.tap(find.byType(TextButton));
      await tester.pump();
      final asset = ballAsset(tester);
      expect(valid, contains(asset));
      seen.add(asset);
    }
    // Sau 50 lần chạm, gần như chắc chắn đã thấy hơn một câu trả lời.
    expect(seen.length, greaterThan(1));
  });
}

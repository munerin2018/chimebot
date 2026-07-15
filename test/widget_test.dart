// 画面が表示されることを確認する簡単なテストです。
// （1秒タイマーを使うので、最後に別画面へ差し替えてタイマーを止めます）

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:chimebot/main.dart';

void main() {
  testWidgets('タイトルと設定が表示される', (WidgetTester tester) async {
    await tester.pumpWidget(const ChimeBotApp());
    await tester.pump();

    expect(find.text('時報bot'), findsOneWidget);
    expect(find.text('通知履歴'), findsOneWidget);

    // 後片付け：HomeScreen を破棄して周期タイマーを止める
    await tester.pumpWidget(const SizedBox());
  });
}

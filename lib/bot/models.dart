// =============================================================
// models.dart
// 時報botの設定に関する定数（通知間隔の選択肢）をまとめます。
// 判定ロジックは chime_logic.dart に分けています。
// =============================================================

// 選べる通知間隔（分）。60は「毎正時（1時間ごと）」。
const List<int> intervalOptions = [1, 5, 10, 15, 30, 60];

// 間隔の表示名
String intervalLabel(int minutes) {
  if (minutes == 60) return '毎正時（1時間ごと）';
  if (minutes == 1) return '1分ごと（動作確認用）';
  return '$minutes分ごと';
}

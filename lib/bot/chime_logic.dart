// =============================================================
// chime_logic.dart
// 「いま時報を鳴らすべきか」の判定と、読み上げ文の作成（純粋ロジック）。
// 画面には触れないので、自動テストもしやすくなっています。
// =============================================================

// その時刻が「時報のタイミング」か（分が間隔で割り切れる）。
//   毎正時(60) … 分が0
//   30分ごと   … 分が0または30
//   15分ごと   … 分が0,15,30,45 …
bool isChimeMinute(int intervalMinutes, DateTime now) {
  return now.minute % intervalMinutes == 0;
}

// 2つの時刻が同じ分か（秒以下は無視）
bool sameMinute(DateTime a, DateTime b) {
  return a.year == b.year &&
      a.month == b.month &&
      a.day == b.day &&
      a.hour == b.hour &&
      a.minute == b.minute;
}

// 実際に鳴らすべきか（オン・時報の分・その分にはまだ鳴らしていない）
bool shouldChime(
  bool enabled,
  int intervalMinutes,
  DateTime now,
  DateTime? lastChimed,
) {
  if (!enabled) return false;
  if (!isChimeMinute(intervalMinutes, now)) return false;
  if (lastChimed != null && sameMinute(lastChimed, now)) return false;
  return true;
}

// 時報の読み上げ文（例: "ただいま 14時00分 です"）
String announce(DateTime now) {
  final m = now.minute.toString().padLeft(2, '0');
  return 'ただいま ${now.hour}時$m分 です';
}

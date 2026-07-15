## 完了

* Flutter（Web）プロジェクトの初期化（パッケージ名 `chimebot`）
* 時報判定ロジック（間隔・重複防止・読み上げ文：純粋ロジック）
* メイン画面（現在時刻・間隔設定・オンオフ・通知履歴）
* 時報発火（実際に音が鳴る＋メッセージ＋履歴）
* 音はWebの音声機能で自作WAVを再生（条件付きインポートでテストも通る）
* `flutter analyze` クリア / テスト合格（widget＋ロジック）/ Webビルド成功

## 作業中

* 動作確認・調整（間隔や音の感じ）

## 未着手

### Phase 4: ブラッシュアップ
* [ ] ブラウザ／OSのプッシュ通知（要ライブラリ。要相談）
* [ ] 設定の保存（要 shared_preferences 等。要相談）
* [ ] 音声読み上げ（TTS）での「ただいま◯時です」
* [ ] 毎正時に時の数だけ鳴らす等の演出
* [ ] Web版としての最適化

## メモ
* 起動: `run.bat` をダブルクリック（または `flutter run -d chrome`）
* 制限: 時報は「アプリ（タブ）を開いている間」に鳴ります。保存・OSプッシュ通知は
  外部ライブラリが必要なため未対応（課題）。
* 主要コード:
  * `lib/main.dart` … 入口・テーマ
  * `lib/bot/models.dart` … 通知間隔の選択肢
  * `lib/bot/chime_logic.dart` … 時報判定・読み上げ文（純粋ロジック）
  * `lib/bot/beep.dart` / `beep_web.dart` / `beep_stub.dart` … 音（環境で切替）
  * `lib/bot/home_screen.dart` … メイン画面（時計・設定・履歴・タイマー）
* テスト:
  * `test/widget_test.dart` … 画面表示
  * `test/chime_logic_test.dart` … 時報判定・読み上げ文

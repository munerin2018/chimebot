// =============================================================
// home_screen.dart
// 時報botのメイン画面。
//   ・現在時刻の表示（1秒ごとに更新）
//   ・通知間隔の設定（毎正時／30・15・10・5・1分ごと）
//   ・オン／オフの切り替え
//   ・時報の時刻になったら音＋メッセージ（履歴）で知らせる
// 判定は chime_logic.dart に分けています。
//
// ※ ブラウザのプッシュ通知は使わず「アプリを開いている間」に鳴らします。
// =============================================================

import 'dart:async';

import 'package:flutter/material.dart';

import 'beep.dart' as beep;
import 'chime_logic.dart';
import 'models.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Timer? _timer;
  DateTime _now = DateTime.now();

  bool _enabled = true; // 時報のオン／オフ
  int _interval = 60; // 通知間隔（分）
  DateTime? _lastChimed; // 最後に鳴った時刻（同じ分に二度鳴らさない）

  final List<String> _history = []; // 通知履歴（新しいものが上）

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => _tick());
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  // 毎秒の処理：時刻更新＋時報チェック
  void _tick() {
    final now = DateTime.now();
    setState(() => _now = now);
    if (shouldChime(_enabled, _interval, now, _lastChimed)) {
      _chime(now);
    }
  }

  // 時報を鳴らす（1回ビープ＋メッセージ）
  void _chime(DateTime now) {
    _lastChimed = now;
    final message = '🔔 ${announce(now)}';
    setState(() => _history.insert(0, message));

    beep.playBeep();
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 3),
        backgroundColor: Colors.teal,
      ));
  }

  void _clearHistory() => setState(_history.clear);

  // ===========================================================
  // 画面
  // ===========================================================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('時報bot'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            tooltip: '音をテスト',
            onPressed: () {
              beep.unlockAudio();
              beep.playBeep();
            },
            icon: const Icon(Icons.volume_up),
          ),
          IconButton(
            tooltip: '履歴を消す',
            onPressed: _history.isEmpty ? null : _clearHistory,
            icon: const Icon(Icons.delete_outline),
          ),
        ],
      ),
      body: Column(
        children: [
          _buildClock(),
          _buildSettings(),
          const Divider(height: 1),
          Expanded(child: _buildHistory()),
        ],
      ),
    );
  }

  // 現在時刻
  Widget _buildClock() {
    final hh = _now.hour.toString().padLeft(2, '0');
    final mm = _now.minute.toString().padLeft(2, '0');
    final ss = _now.second.toString().padLeft(2, '0');
    return Container(
      width: double.infinity,
      color: Colors.teal.shade50,
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Column(
        children: [
          Text('$hh:$mm:$ss',
              style:
                  const TextStyle(fontSize: 44, fontWeight: FontWeight.bold)),
          Text(_enabled ? '時報：ON（${intervalLabel(_interval)}）' : '時報：OFF',
              style: TextStyle(
                  color: _enabled ? Colors.teal : Colors.black45,
                  fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  // 設定（オンオフ＋間隔）
  Widget _buildSettings() {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          const Text('時報', style: TextStyle(fontWeight: FontWeight.bold)),
          Switch(
            value: _enabled,
            activeColor: Colors.teal,
            onChanged: (v) {
              beep.unlockAudio(); // 操作時に音声を有効化
              setState(() => _enabled = v);
            },
          ),
          const Spacer(),
          const Text('間隔　'),
          DropdownButton<int>(
            value: _interval,
            onChanged: (v) {
              if (v != null) {
                beep.unlockAudio();
                setState(() => _interval = v);
              }
            },
            items: [
              for (final m in intervalOptions)
                DropdownMenuItem(value: m, child: Text(intervalLabel(m))),
            ],
          ),
        ],
      ),
    );
  }

  // 通知履歴
  Widget _buildHistory() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 8, 16, 4),
          child: Text('通知履歴', style: TextStyle(fontWeight: FontWeight.bold)),
        ),
        Expanded(
          child: _history.isEmpty
              ? const Center(
                  child: Text('まだ時報はありません',
                      style: TextStyle(color: Colors.black45)))
              : ListView.builder(
                  itemCount: _history.length,
                  itemBuilder: (context, i) => ListTile(
                    dense: true,
                    leading:
                        const Icon(Icons.access_time, color: Colors.teal),
                    title: Text(_history[i]),
                  ),
                ),
        ),
      ],
    );
  }
}

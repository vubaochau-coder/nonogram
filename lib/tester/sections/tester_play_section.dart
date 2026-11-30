import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:nonogram/data/nonogram_repository.dart';
import 'package:provider/provider.dart';

import '../tester_settings.dart';
import '../widgets/tester_frame.dart';

/// Levels: the "Solve now" button, and jumping the campaign to any level
/// (complete levels 1..x) to reach a level quickly or test finishing the
/// last one.
class TesterPlaySection extends StatefulWidget {
  const TesterPlaySection({super.key, this.repository});

  final NonogramRepository? repository;

  @override
  State<TesterPlaySection> createState() => _TesterPlaySectionState();
}

class _TesterPlaySectionState extends State<TesterPlaySection> {
  final _count = TextEditingController();
  int? _total;
  int _completed = 0;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _reload();
  }

  @override
  void dispose() {
    _count.dispose();
    super.dispose();
  }

  Future<void> _reload() async {
    final repository = widget.repository;
    if (repository == null) return;
    final overview = await repository.getCampaignOverview();
    if (!mounted) return;
    setState(() {
      _total = overview.totalLevels;
      _completed = overview.completedCount;
    });
  }

  Future<void> _completeUpTo(int count) async {
    final repository = widget.repository;
    if (repository == null) return;
    if (count == 0) {
      final ok = await testerConfirm(
        context,
        title: 'Xoá tiến độ màn chơi?',
        message: 'Xoá mọi màn đã hoàn thành và ván dở, như người chơi mới.',
      );
      if (ok != true) return;
    }
    setState(() => _busy = true);
    try {
      await repository.debugCompleteUpTo(count);
      await _reload();
    } finally {
      if (mounted) setState(() => _busy = false);
    }
    if (!mounted) return;
    final total = _total ?? 0;
    testerToast(
      context,
      count >= total
          ? 'Đã hoàn thành cả $total màn'
          : 'Đã hoàn thành $count màn, màn tiếp theo: ${count + 1}',
    );
  }

  void _completeTyped() {
    final total = _total ?? 0;
    final count = int.tryParse(_count.text.trim());
    if (count == null || count < 0 || count > total) {
      testerToast(context, 'Nhập số từ 0 đến $total');
      return;
    }
    _completeUpTo(count);
  }

  @override
  Widget build(BuildContext context) {
    final tester = context.watch<TesterSettings>();
    final total = _total;
    return TesterSection(
      title: 'Màn chơi',
      children: [
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: const Text('Nút ⚡ "Giải ngay" trong màn chơi'),
          subtitle: const Text(
            'Trên thanh tiêu đề (màn ngang: cột trái). Bấm là tô đúng đáp án '
            'và hoàn thành màn như khi tự giải.',
          ),
          value: tester.showSolveButton,
          onChanged: tester.setShowSolveButton,
        ),
        if (total != null) ..._progressControls(total),
      ],
    );
  }

  List<Widget> _progressControls(int total) {
    VoidCallback? run(int count) => _busy ? null : () => _completeUpTo(count);
    return [
      const Divider(),
      TesterInfo('Đã hoàn thành', '$_completed/$total màn'),
      const SizedBox(height: 8),
      TextField(
        controller: _count,
        keyboardType: TextInputType.number,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        decoration: InputDecoration(
          labelText: 'Hoàn thành tới màn (0–$total)',
          isDense: true,
          border: const OutlineInputBorder(),
        ),
        onSubmitted: (_) => _completeTyped(),
      ),
      TesterButtons([
        TesterBtn('Hoàn thành tới màn này', _busy ? null : _completeTyped),
        TesterBtn('Tới màn cuối', total > 0 ? run(total - 1) : null),
        TesterBtn('Hoàn thành hết', run(total), primary: true),
      ]),
      TesterButtons([TesterBtn('Xoá tiến độ', run(0), danger: true)]),
      const TesterNote(
        'Coi như đã giải các màn 1..x (mỗi màn 1 phút), xoá ván dở; màn x + 1 '
        'là màn tiếp theo. "Tới màn cuối" để test giải xong màn cuối cùng.',
      ),
    ];
  }
}

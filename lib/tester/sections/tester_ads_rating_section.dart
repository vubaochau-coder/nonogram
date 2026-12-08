import 'package:flutter/material.dart';
import 'package:nonogram/rating/app_rating.dart';
import 'package:provider/provider.dart';

import '../tester_settings.dart';
import '../widgets/tester_frame.dart';

/// Quảng cáo xen kẽ và lời mời đánh giá.
class TesterAdsRatingSection extends StatelessWidget {
  const TesterAdsRatingSection({super.key, required this.rating});

  final AppRatingController? rating;

  @override
  Widget build(BuildContext context) {
    final tester = context.watch<TesterSettings>();
    final rating = this.rating;
    return TesterSection(
      title: 'Quảng cáo & đánh giá',
      children: [
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: const Text('Bỏ giãn cách quảng cáo xen kẽ'),
          subtitle: const Text(
            'Rời màn hoàn thành nào cũng hiện quảng cáo xen kẽ (thay vì 10 '
            'phút một lần). Đã mua gói thì vẫn không hiện.',
          ),
          value: tester.adsNoInterval,
          onChanged: tester.setAdsNoInterval,
        ),
        if (rating != null)
          StatefulBuilder(
            builder: (context, setState) => Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TesterInfo(
                  'Lời mời đánh giá',
                  rating.state.answered
                      ? 'đã trả lời (bản cũ)'
                      : 'đã hỏi ${rating.state.prompts} lần',
                ),
                TesterButtons([
                  TesterBtn('Đặt lại lời mời đánh giá', () async {
                    await rating.debugReset();
                    setState(() {});
                    if (context.mounted) {
                      testerToast(
                        context,
                        'Đã đặt lại: hỏi khi rời màn hoàn thành, từ màn đã giải '
                        'thứ ${rating.policy.firstAfter}',
                      );
                    }
                  }),
                  TesterBtn('Hiện thẻ đánh giá của Play', () async {
                    await rating.debugRequest();
                    if (context.mounted) {
                      testerToast(
                        context,
                        'Đã gọi API. Thẻ chỉ hiện ở bản cài từ Google Play và '
                        'Play tự giới hạn số lần hiện',
                      );
                    }
                  }),
                ]),
              ],
            ),
          ),
      ],
    );
  }
}

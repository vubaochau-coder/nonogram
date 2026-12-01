import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nonogram/ads/ad_scope.dart';
import 'package:nonogram/core/app_route_intent.dart';
import 'package:nonogram/data/nonogram_repository.dart';
import 'package:nonogram/rating/app_rating_dialog.dart';

import 'bloc/nonogram_play_bloc.dart';
import 'bloc/nonogram_play_event.dart';

/// Next level, or the finale screen once every level is solved.
Future<void> leaveCompletionToNextLevel(BuildContext context) async {
  final bloc = context.read<NonogramPlayBloc>();
  final repository = context.read<NonogramRepository>();
  final navigator = Navigator.of(context);
  await _onLeaveCompletion(context);
  if (bloc.isClosed) return;
  if (await repository.getNextPlayableLevel() == null) {
    navigator.pushReplacement(const NonogramFinaleIntent().route());
    return;
  }
  bloc.add(const NextLevelRequested());
}

/// Rời màn hoàn thành là lúc nghỉ tự nhiên: hỏi đánh giá app nếu đến lúc,
/// không thì có thể hiện quảng cáo xen kẽ (đã giới hạn tần suất). Không hiện
/// cả hai cùng lúc.
Future<void> _onLeaveCompletion(BuildContext context) async {
  final ads = context.ads;
  final solved =
      (await context.read<NonogramRepository>().getCompletedProgress()).length;
  if (!context.mounted) return;
  if (await maybeAskForRating(context, solved)) return;
  await ads.onLevelCompleteExit();
}

/// Back to the dashboard from the completion screen.
Future<void> leaveCompletionToDashboard(BuildContext context) async {
  final navigator = Navigator.of(context);
  await _onLeaveCompletion(context);
  navigator.maybePop();
}

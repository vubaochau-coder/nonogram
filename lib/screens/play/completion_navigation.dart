import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nonogram/ads/ad_scope.dart';
import 'package:nonogram/core/app_route_intent.dart';
import 'package:nonogram/data/nonogram_repository.dart';
import 'package:nonogram/rating/app_rating.dart';
import 'package:provider/provider.dart';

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
  final rating = _ratingOf(context);
  if (rating != null && await rating.maybeRequest(solved)) return;
  await ads.onLevelCompleteExit();
}

/// Only provided on Android: none on iOS, web and in tests.
AppRatingController? _ratingOf(BuildContext context) {
  try {
    return context.read<AppRatingController>();
  } on ProviderNotFoundException {
    return null;
  }
}

/// Leaves the completion screen of a custom level, back to Create (or to
/// the home screen with [toHome]). An interstitial may show first, with the
/// same frequency cap as campaign levels; no rating prompt, which counts
/// campaign levels only.
Future<void> leaveCustomCompletion(
  BuildContext context, {
  bool toHome = false,
}) async {
  final navigator = Navigator.of(context);
  await context.ads.onLevelCompleteExit();
  toHome ? navigator.popUntil((r) => r.isFirst) : navigator.maybePop();
}

/// Back to the dashboard from the completion screen.
Future<void> leaveCompletionToDashboard(BuildContext context) async {
  final navigator = Navigator.of(context);
  await _onLeaveCompletion(context);
  navigator.maybePop();
}

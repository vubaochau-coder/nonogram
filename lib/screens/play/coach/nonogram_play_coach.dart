import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:nonogram/core/context_ext.dart';
import 'package:nonogram/l10n/app_localizations.dart';

import '../../coach/coach_tour.dart';
import '../../coach/coach_tour_step.dart';

/// Các bước hướng dẫn thao tác trong màn chơi.
enum NonogramCoachStep { hint, wand, mode, drag, longPress, rotate, scroll }

/// Yêu cầu mở lại hướng dẫn thao tác (từ hộp thoại cài đặt). Bàn chơi lắng
/// nghe và hiện lại toàn bộ các bước.
class NonogramCoachReplayNotifier extends ChangeNotifier {
  void requestReplay() => notifyListeners();

  /// Nút xoay màn hình ở cột trái khi màn ngang (nằm ngoài bàn chơi), để
  /// bước "xoay màn hình" làm nổi bật được nó.
  final GlobalKey railRotateKey = GlobalKey(debugLabel: 'coach-rotate-rail');
}

/// Vị trí cần làm nổi bật cho từng bước, tính lại mỗi lần dựng (xoay màn
/// hình, toàn màn hình...). Trả về null thì bước đó hiện thẻ ở giữa màn,
/// không có vùng sáng.
typedef NonogramCoachTargetResolver = Rect? Function(NonogramCoachStep step);

/// Phủ lớp hướng dẫn lên toàn màn hình, lần lượt từng bước trong [steps]
/// (khung chung ở `screens/coach/`). Hoàn tất khi người chơi xem hết hoặc
/// bỏ qua.
Future<void> showNonogramPlayCoach(
  BuildContext context, {
  required List<NonogramCoachStep> steps,
  required NonogramCoachTargetResolver targetFor,
}) {
  final l10n = context.l10n;
  return showCoachTour(
    context,
    steps: [
      for (final step in steps)
        _tourStep(_contentFor(l10n, step), () => targetFor(step)),
    ],
  );
}

CoachTourStep _tourStep(
  ({IconData icon, String title, String body}) content,
  Rect? Function() target,
) => CoachTourStep(
  icon: content.icon,
  title: content.title,
  body: content.body,
  target: target,
);

({IconData icon, String title, String body}) _contentFor(
  AppLocalizations l10n,
  NonogramCoachStep step,
) {
  return switch (step) {
    NonogramCoachStep.hint => (
      icon: LucideIcons.lightbulb,
      title: l10n.nonogramCoachHintTitle,
      body: l10n.nonogramCoachHintBody,
    ),
    NonogramCoachStep.wand => (
      icon: LucideIcons.wand2,
      title: l10n.nonogramCoachWandTitle,
      body: l10n.nonogramCoachWandBody,
    ),
    NonogramCoachStep.mode => (
      icon: LucideIcons.squareStack,
      title: l10n.nonogramCoachModeTitle,
      body: l10n.nonogramCoachModeBody,
    ),
    NonogramCoachStep.drag => (
      icon: LucideIcons.moveHorizontal,
      title: l10n.nonogramCoachDragTitle,
      body: l10n.nonogramCoachDragBody,
    ),
    NonogramCoachStep.longPress => (
      icon: LucideIcons.pointer,
      title: l10n.nonogramCoachLongPressTitle,
      body: l10n.nonogramCoachLongPressBody,
    ),
    NonogramCoachStep.rotate => (
      icon: LucideIcons.smartphone,
      title: l10n.nonogramCoachRotateTitle,
      body: l10n.nonogramCoachRotateBody,
    ),
    NonogramCoachStep.scroll => (
      icon: LucideIcons.move,
      title: l10n.nonogramCoachScrollTitle,
      body: l10n.nonogramCoachScrollBody,
    ),
  };
}

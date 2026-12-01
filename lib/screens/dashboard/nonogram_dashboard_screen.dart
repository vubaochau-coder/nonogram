import 'package:flutter/material.dart';
import 'package:nonogram/screens/create/widgets/create_entry_card_widget.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nonogram/checkin/check_in_dashboard.dart';
import 'package:nonogram/core/app_route_intent.dart';
import 'package:nonogram/core/context_ext.dart';

import 'bloc/nonogram_dashboard_bloc.dart';
import 'bloc/nonogram_dashboard_event.dart';
import 'sections/nonogram_dashboard_hero_section.dart';
import 'sections/nonogram_dashboard_progress_section.dart';
import 'sections/nonogram_dashboard_recent_section.dart';

class NonogramDashboardScreen extends StatelessWidget {
  const NonogramDashboardScreen({super.key, this.showTutorialOnStart = false});

  /// Mở bài hướng dẫn "Cách chơi" ngay khi vào (lần đầu mở app).
  final bool showTutorialOnStart;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) {
        return NonogramDashboardBloc(repository: context.read())
          ..add(const DashboardInitialized());
      },
      child: _NonogramDashboardView(showTutorialOnStart: showTutorialOnStart),
    );
  }
}

class _NonogramDashboardView extends StatefulWidget {
  const _NonogramDashboardView({required this.showTutorialOnStart});

  final bool showTutorialOnStart;

  @override
  State<_NonogramDashboardView> createState() => _NonogramDashboardViewState();
}

class _NonogramDashboardViewState extends State<_NonogramDashboardView> {
  @override
  void initState() {
    super.initState();
    if (widget.showTutorialOnStart) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _openTutorial());
    }
  }

  /// Học xong mà chọn "Xem các kỹ thuật giải" thì mở tiếp trang lý thuyết.
  Future<void> _openTutorial() async {
    if (!mounted) return;
    final showTechniques = await context.navigate(
      const NonogramTutorialIntent(),
    );
    if (!mounted || showTechniques != true) return;
    await context.navigate(const NonogramGuideIntent());
  }

  @override
  Widget build(BuildContext context) {
    // Điểm danh, giao diện, ngôn ngữ, trợ giúp và gói không quảng cáo nằm ở
    // các tab "Điểm danh" và "Tôi".
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: CustomScrollView(
          slivers: [
            SliverAppBar(
              pinned: true,
              titleSpacing: 20,
              title: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(9),
                    child: Image.asset(
                      'assets/branding/logo.png',
                      width: 32,
                      height: 32,
                      cacheWidth: 96,
                      filterQuality: FilterQuality.medium,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(context.l10n.appTitle, style: context.titleLarge),
                ],
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
              sliver: SliverList.list(
                children: const [
                  NonogramDashboardHeroSection(),
                  SizedBox(height: 16),
                  CreateEntryCardWidget(),
                  SizedBox(height: 20),
                  // Tự có lề dưới 20 khi hiện; ẩn thì không chiếm chỗ.
                  DailyUsesReminder(),
                  NonogramDashboardProgressSection(),
                  SizedBox(height: 20),
                  NonogramDashboardRecentSection(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

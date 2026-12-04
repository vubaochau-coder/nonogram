// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get appTitle => 'Pixel Nonogram';

  @override
  String get commonCancel => 'Hủy';

  @override
  String get commonRetry => 'Thử lại';

  @override
  String get commonSave => 'Lưu';

  @override
  String nonogramDashboardContinueLevel(int level) {
    return 'Màn $level';
  }

  @override
  String get nonogramDashboardProgressSectionTitle => 'Tiến trình của bạn';

  @override
  String get nonogramDashboardStatCompleted => 'Đã hoàn thành';

  @override
  String get nonogramGuideIntro =>
      'Nonogram là trò chơi giải đố logic với quy luật đơn giản nhưng đầy thử thách. Mục tiêu là tìm ra bức tranh ẩn sau các ô vuông bằng cách tô màu dựa trên các con số chỉ dẫn.';

  @override
  String get nonogramGuideMethodDivisionDesc =>
      'Nếu nối hai đoạn đã tô sẽ tạo ra một khối lớn hơn số lớn nhất, ô ở giữa chúng chắc chắn trống. Đánh X để tách chúng ra.';

  @override
  String get nonogramGuideMethodDivisionTitle => '5. Sự chia cắt';

  @override
  String get nonogramGuideMethodDoublePositioningDesc =>
      'Đôi khi một ô đã tô chỉ có thể thuộc về một hoặc hai con số. Thử từng khả năng: ô nào trống trong mọi khả năng thì đánh X.';

  @override
  String get nonogramGuideMethodDoublePositioningTitle => '6. Định vị kép';

  @override
  String get nonogramGuideMethodInaccessibilityDesc =>
      'Những ô mà không khối nào chạm tới được thì chắc chắn trống. Thử đặt từng khối ở vị trí xa nhất quanh các ô đã tô; mọi ô nằm ngoài phạm vi đó đều đánh X.';

  @override
  String get nonogramGuideMethodInaccessibilityTitle => '3. Không thể tiếp cận';

  @override
  String get nonogramGuideMethodNotFitDesc =>
      'Một khoảng trống giữa các dấu X (hoặc giữa dấu X và biên) ngắn hơn mọi con số có thể đặt vào đó thì không chứa được khối nào: đánh X cho cả khoảng đó.';

  @override
  String get nonogramGuideMethodNotFitTitle => '4. Không vừa khoảng trống';

  @override
  String get nonogramGuideMethodSuperpositionMultiDesc =>
      'Khi có nhiều số, đẩy cả nhóm sát sang trái (giữa các khối luôn chừa 1 ô trống), rồi sát sang phải. Ô nào được cùng một khối phủ ở cả hai vị trí thì chắc chắn được tô. Mẹo tính nhanh: cộng các số và các ô trống ở giữa; phần dư chính là số ô mỗi khối có thể xê dịch.';

  @override
  String get nonogramGuideMethodSuperpositionMultiTitle =>
      'Chồng lấp (Trường hợp đa số)';

  @override
  String get nonogramGuideMethodSuperpositionSimpleDesc =>
      'Nếu một số lớn hơn nửa chiều dài hàng, một phần của nó luôn được tô. Hãy tưởng tượng đẩy khối sát hẳn sang trái, rồi sát hẳn sang phải: những ô khối phủ ở cả hai lần chắc chắn được tô. Ví dụ: 7 trong 10 ô luôn tô 4 ô ở giữa.';

  @override
  String get nonogramGuideMethodSuperpositionSimpleTitle =>
      'Chồng lấp (Trường hợp đơn số)';

  @override
  String get nonogramGuideMethodWallPushingDesc =>
      'Một ô đã tô nằm gần biên sẽ giới hạn vị trí của khối chứa nó. Khối không thể vượt ra ngoài biên nên phải kéo dài về phía ngược lại. Ví dụ: số 5 với ô thứ 4 đã tô: dù đẩy sát biên trái, khối vẫn phủ ô thứ 5.';

  @override
  String get nonogramGuideMethodWallPushingTitle => '2. Đẩy từ biên';

  @override
  String get nonogramGuideRuleDesc =>
      'Mỗi con số biểu thị một nhóm ô được tô liền nhau trong hàng hoặc cột đó. Nếu có nhiều số, chúng biểu thị các nhóm riêng biệt, và giữa hai nhóm luôn phải có ít nhất 1 ô trống. Ví dụ, 3 1 nghĩa là một nhóm 3 ô tô liền nhau, sau đó là ít nhất 1 ô trống, rồi đến một nhóm 1 ô.';

  @override
  String get nonogramGuideRuleTitle =>
      'Quy luật cốt lõi: ý nghĩa của các con số';

  @override
  String get nonogramGuideTitle => 'Các kỹ thuật giải Nonogram';

  @override
  String nonogramHistoryCompletedOn(String date) {
    return 'Hoàn thành lúc $date';
  }

  @override
  String get nonogramHistoryDetailNotFound =>
      'Không tìm thấy chi tiết màn chơi.';

  @override
  String get nonogramHistoryEmpty => 'Chưa có màn chơi nào hoàn thành.';

  @override
  String nonogramHistoryLevel(int n) {
    return 'Màn $n';
  }

  @override
  String get nonogramHistoryTitle => 'Kết quả';

  @override
  String get nonogramPlayActionNextLevelFixed => 'Màn Tiếp Theo';

  @override
  String get nonogramPlayActionShowClues => 'Hiện gợi ý';

  @override
  String nonogramPlayCompletionMessage(int level) {
    return 'Chúc mừng! Bạn đã hoàn thành Màn $level.';
  }

  @override
  String get nonogramPlayCompletionTitle => 'Giải đố thành công!';

  @override
  String nonogramPlayDurationFormat(int minutes, int seconds) {
    return '${minutes}p ${seconds}s';
  }

  @override
  String nonogramPlayHintLabel(int count) {
    return 'Gợi ý ($count)';
  }

  @override
  String get nonogramPlayNoNextLevelToast => 'Hiện chưa có màn tiếp theo.';

  @override
  String get nonogramPlayPageTitle => 'Nonogram';

  @override
  String get nonogramSettingsTitle => 'Cài đặt';

  @override
  String get nonogramDashboardContinueNext => 'Thử thách tiếp theo';

  @override
  String get nonogramDashboardPlay => 'Chơi';

  @override
  String get nonogramDashboardResumeAction => 'Chơi tiếp';

  @override
  String get nonogramDashboardInProgressBadge => 'Đang chơi dở';

  @override
  String nonogramDashboardDifficulty(String value) {
    return 'Độ khó $value';
  }

  @override
  String nonogramDashboardSolvedOfTotal(int completed, int total) {
    return 'Đã giải $completed/$total màn';
  }

  @override
  String get nonogramDashboardStatFastest => 'Nhanh nhất';

  @override
  String get nonogramDashboardStatTotalTime => 'Tổng thời gian';

  @override
  String get nonogramDashboardRecentTitle => 'Vừa giải xong';

  @override
  String get nonogramDashboardSeeAll => 'Xem tất cả';

  @override
  String get nonogramDashboardRecentEmpty =>
      'Giải màn đầu tiên để bắt đầu bộ sưu tập tranh của bạn.';

  @override
  String get nonogramDashboardAllDoneTitle => 'Bạn đã giải hết mọi màn!';

  @override
  String nonogramDashboardAllDoneDesc(int total) {
    return 'Bạn đã hoàn thành cả $total màn. Màn mới sẽ có trong bản cập nhật tới.';
  }

  @override
  String nonogramDurationHoursMinutes(int hours, int minutes) {
    return '$hours giờ $minutes phút';
  }

  @override
  String nonogramHistoryBestTime(String time) {
    return 'Kỷ lục $time';
  }

  @override
  String get nonogramPlayActionDashboard => 'Trang chủ';

  @override
  String get appThemeTitle => 'Giao diện';

  @override
  String get appThemeLight => 'Sáng';

  @override
  String get appThemeDark => 'Tối';

  @override
  String get nonogramPlayModeFill => 'Chế độ tô';

  @override
  String get nonogramPlayModeMark => 'Chế độ đánh X';

  @override
  String get nonogramSettingsRestart => 'Chơi lại từ đầu';

  @override
  String get nonogramSettingsRestartConfirmTitle => 'Chơi lại từ đầu?';

  @override
  String get nonogramSettingsRestartConfirmMessage =>
      'Toàn bộ ô đã tô và đánh X của màn này sẽ bị xoá. Các ô có dấu sao (mở bằng gợi ý / gậy phép) được giữ lại.';

  @override
  String get commonClose => 'Đóng';

  @override
  String get nonogramSettingsRestartConfirm => 'Chơi lại';

  @override
  String get nonogramTutorialTitle => 'Hướng dẫn cho người mới';

  @override
  String get nonogramTutorialSkip => 'Bỏ qua';

  @override
  String get nonogramTutorialWelcomeTitle =>
      'Chào mừng đến với Pixel Nonogram!';

  @override
  String get nonogramTutorialWelcome =>
      'Cùng học luật chơi cơ bản qua một câu đố 5×5 nhỏ.';

  @override
  String get nonogramTutorialInfoFree => 'Miễn phí chơi toàn bộ các màn.';

  @override
  String get nonogramTutorialInfoAds =>
      'Có thể xem quảng cáo (tuỳ chọn) để nhận thêm gợi ý và gậy phép. Đôi khi có quảng cáo giữa các màn.';

  @override
  String get nonogramTutorialInfoPremium =>
      'Mua một lần để tắt quảng cáo giữa các màn và nhận thêm gợi ý, gậy phép dùng trong ngày mỗi lần điểm danh.';

  @override
  String get nonogramTutorialStart => 'Bắt đầu';

  @override
  String get nonogramTutorialSwitchToFill =>
      'Câu đố được giải bằng cách tô các ô vuông. Chạm vào nút bên dưới để chuyển sang chế độ tô.';

  @override
  String get nonogramTutorialClueIsCount =>
      'Con số cho biết hàng đó có bao nhiêu ô được tô. Hàng này có 5 ô, hãy tô hết!';

  @override
  String get nonogramTutorialDragNote =>
      'Mẹo: có thể kéo ngón tay qua cả hàng để tô một lần.';

  @override
  String get nonogramTutorialEdgeCell =>
      'Ô cuối đã được tô sẵn. Khối 4 ô phải chứa ô đó nên chỉ có một cách đặt: tô 3 ô bên trái nó.';

  @override
  String get nonogramTutorialMultipleClues =>
      'Nhiều số nghĩa là nhiều khối, giữa các khối luôn có ít nhất một ô trống. 2 2 chỉ có đúng một cách xếp vừa 5 ô này.';

  @override
  String get nonogramTutorialClueOrder =>
      'Thứ tự cũng quan trọng: 3 1 nghĩa là khối 3 ô đứng trước, rồi mới tới khối 1 ô.';

  @override
  String get nonogramTutorialColumns =>
      'Các cột cũng có số, đọc từ trên xuống. Chuyển sang chế độ X để đánh dấu những ô chắc chắn bỏ trống.';

  @override
  String get nonogramTutorialMarkEmpty =>
      'Cột có dấu ✓ đã đủ ô tô. Đánh X vào các ô còn trống của những cột đó.';

  @override
  String get nonogramTutorialOneCellLeft =>
      'Số 1 của hàng cuối giờ chỉ còn đúng một chỗ. Chuyển lại sang chế độ tô.';

  @override
  String get nonogramTutorialFinish => 'Tô ô cuối cùng để hoàn thành câu đố!';

  @override
  String get nonogramTutorialDoneTitle => 'Tuyệt vời!';

  @override
  String get nonogramTutorialDone =>
      'Bạn đã sẵn sàng! Ở các màn lớn, kéo bằng hai ngón (hoặc kéo từ chỗ trống ngoài lưới) để di chuyển bàn chơi, app sẽ nhắc khi bạn gặp màn lớn đầu tiên.';

  @override
  String get nonogramTutorialShowTechniques => 'Xem các kỹ thuật giải';

  @override
  String get nonogramTutorialPlay => 'Bắt đầu chơi';

  @override
  String get nonogramGuideTutorialCardTitle => 'Học qua bài tập';

  @override
  String get nonogramGuideTutorialCardDesc =>
      'Học luật chơi, các thao tác và những kỹ thuật giải chính qua từng bước chơi thử.';

  @override
  String get nonogramGuideRoutineTitle => 'Bắt đầu từ đâu';

  @override
  String get nonogramGuideRoutineTip1 =>
      'Bắt đầu với các số lớn. Nếu một số lớn hơn nửa chiều dài hàng, một phần của nó đã chắc chắn được tô (xem kỹ thuật 1 bên dưới).';

  @override
  String get nonogramGuideRoutineTip2 =>
      'Giải các hàng dễ trước: 0 nghĩa là cả hàng trống, còn nếu tổng các số cộng với 1 ô trống giữa mỗi số bằng đúng chiều dài hàng thì chỉ có một cách xếp.';

  @override
  String get nonogramGuideRoutineTip3 =>
      'Đánh X vào những ô bạn biết chắc là trống. Một dấu X cũng hữu ích như một ô đã tô.';

  @override
  String get nonogramGuideRoutineTip4 =>
      'Chuyển qua lại giữa hàng và cột. Mỗi ô bạn giải được là một manh mối mới cho hàng hoặc cột cắt qua nó.';

  @override
  String get nonogramGuideRoutineTip5 =>
      'Đừng đoán mò. Khi bí, hãy tìm hàng hoặc cột còn ít ô chưa biết nhất, hoặc dùng gợi ý.';

  @override
  String nonogramGuideExample(int number) {
    return 'Ví dụ $number';
  }

  @override
  String get nonogramGuideExampleSingle => 'Ví dụ';

  @override
  String get nonogramGuideLegendTitle => 'Cách đọc hình minh hoạ';

  @override
  String get nonogramGuideLegendFilled => 'Ô đã tô';

  @override
  String get nonogramGuideLegendTrial => 'Thử đặt khối';

  @override
  String get nonogramGuideLegendCross => 'Ô trống (X)';

  @override
  String get nonogramGuideLegendResult => 'Kết quả suy ra được';

  @override
  String get nonogramGuideMethodLineDoneTitle => 'Hàng đã đủ';

  @override
  String get nonogramGuideMethodLineDoneDesc =>
      'Khi mọi khối của một hàng đã nằm đúng chỗ, tất cả các ô còn lại của hàng đó đều trống: đánh X cho chúng. Hàng có số 0 thì trống ngay từ đầu.';

  @override
  String get nonogramPlayInfoHide => 'Ẩn thông tin màn';

  @override
  String get nonogramPlayWandLabel => 'Gậy phép';

  @override
  String get nonogramPlayUndo => 'Hoàn tác';

  @override
  String get nonogramPlayDragTip =>
      'Kéo ngón tay qua các ô để tô nhiều ô một lần.';

  @override
  String get nonogramPlayWandSelectPrompt =>
      'Chạm vào dãy số của hàng hoặc cột cần hiện đáp án';

  @override
  String get nonogramPlayWandRowSolved =>
      'Hàng này đã đúng rồi, hãy chọn hàng hoặc cột khác.';

  @override
  String get nonogramPlayWandColSolved =>
      'Cột này đã đúng rồi, hãy chọn hàng hoặc cột khác.';

  @override
  String get nonogramSettingsControlsGuide => 'Hướng dẫn thao tác';

  @override
  String get nonogramCoachSkip => 'Bỏ qua';

  @override
  String get nonogramCoachNext => 'Tiếp';

  @override
  String get nonogramCoachDone => 'Đã hiểu';

  @override
  String nonogramCoachStep(int current, int total) {
    return '$current/$total';
  }

  @override
  String get nonogramCoachHintTitle => 'Gợi ý';

  @override
  String get nonogramCoachHintBody =>
      'Tô giúp 5 ô đúng (ô cần tô mà bạn chưa tô), chọn ngẫu nhiên trên cả bàn chơi. Các ô này có dấu sao: không đổi được và được giữ lại kể cả khi chơi lại từ đầu. Mỗi màn có 3 lượt.';

  @override
  String get nonogramCoachWandTitle => 'Gậy phép';

  @override
  String get nonogramCoachWandBody =>
      'Chạm vào gậy phép, rồi chạm vào dãy số của hàng hoặc cột bạn muốn: đáp án của trọn hàng/cột đó sẽ hiện ra và được đánh dấu sao, giữ lại kể cả khi chơi lại. Mỗi màn có 1 lượt.';

  @override
  String get nonogramCoachModeTitle => 'Tô hay đánh X';

  @override
  String get nonogramCoachModeBody =>
      'Chọn việc sẽ làm khi chạm vào ô: tô ô, hoặc đánh X để ghi nhớ ô chắc chắn trống. Chạm vào nút để đổi chế độ.';

  @override
  String get nonogramCoachDragTitle => 'Kéo để tô nhiều ô';

  @override
  String get nonogramCoachDragBody =>
      'Đặt ngón tay lên một ô rồi kéo qua các ô khác: mọi ô ngón tay đi qua đều được tô (hoặc đánh X khi ở chế độ X) trong một lần. Bắt đầu kéo từ ô đã tô thì sẽ xoá các ô đi qua.';

  @override
  String get nonogramCoachLongPressTitle => 'Nhấn giữ để làm ngược lại';

  @override
  String get nonogramCoachLongPressBody =>
      'Nhấn giữ một ô để làm việc ngược với chế độ đang chọn: đang tô thì đánh X, đang đánh X thì tô. Khi máy rung nhẹ là đã xong, có thể nhấc tay.';

  @override
  String get nonogramCoachRotateTitle => 'Chơi màn hình ngang';

  @override
  String get nonogramCoachRotateBody =>
      'Chạm để xoay ngang bàn chơi, tiện cho các màn rộng; các nút chuyển sang hai bên. Chạm lần nữa để quay lại màn hình dọc.';

  @override
  String get nonogramCoachScrollTitle => 'Di chuyển trên màn lớn';

  @override
  String get nonogramCoachScrollBody =>
      'Màn lớn không vừa màn hình: kéo bằng hai ngón, hoặc kéo từ chỗ trống ngoài lưới để di chuyển bàn chơi. Kéo trên dãy số để xem các số bị che (số \"+N\" ở góc cho biết còn bao nhiêu).';

  @override
  String get nonogramTutorialRulesDoneTitle => 'Bạn đã nắm luật chơi!';

  @override
  String get nonogramTutorialRulesDone =>
      'Tiếp theo, cùng thực hành các thao tác và công cụ hỗ trợ trên một câu đố khác: kéo để tô nhanh, nhấn giữ để đánh X, gợi ý và gậy phép.';

  @override
  String get nonogramTutorialContinue => 'Tiếp tục';

  @override
  String get nonogramTutorialLater => 'Để sau, chơi luôn';

  @override
  String get nonogramTutorialDragRow =>
      'Mẹo: kéo ngón tay qua nhiều ô để tô liền một lúc. Hàng đầu có 5 ô, hãy kéo một đường qua cả hàng!';

  @override
  String get nonogramTutorialLongPressMark =>
      '1 1 1 vừa khít 5 ô nên ô thứ 2 và thứ 4 chắc chắn trống. Không cần đổi chế độ: nhấn giữ từng ô để đánh X, máy rung nhẹ là xong.';

  @override
  String get nonogramTutorialUseHint =>
      'Bí rồi? Chạm vào nút Gợi ý: app sẽ tô giúp 5 ô đúng ở vị trí ngẫu nhiên. Mỗi màn có 3 lượt.';

  @override
  String get nonogramTutorialActivateWand =>
      'Gợi ý vừa tô giúp 5 ô có dấu sao: các ô này đã khoá, không bị xoá kể cả khi chơi lại. Muốn hiện trọn một hàng hoặc cột do bạn chọn thì dùng gậy phép: chạm vào nút gậy phép.';

  @override
  String get nonogramTutorialPickWandLine =>
      'Giờ chạm vào dãy số của hàng cuối cùng để hiện đáp án hàng đó. Mỗi màn có 1 lượt gậy phép.';

  @override
  String get nonogramTutorialFinishTools =>
      'Tô nốt các ô còn lại để hoàn thành. Kéo dọc theo cột để tô nhanh hơn.';

  @override
  String get nonogramTutorialToolsDoneTitle => 'Bạn đã thạo thao tác!';

  @override
  String get nonogramTutorialToolsDone =>
      'Câu đố thật lớn hơn, và hầu hết các hàng không thể giải ngay chỉ bằng một cái nhìn. Tiếp theo, cùng học các kỹ thuật giải trên một câu đố 8×8.';

  @override
  String get nonogramTutorialOverlapSingle =>
      'Ở câu đố lớn, hãy tìm số lớn trước. Khối 6 có 3 cách đặt trong 8 ô này, nền xanh nháy lần lượt từng cách. Ô nào sáng ở mọi cách thì chắc chắn được tô: tô 4 ô trong khung vàng.';

  @override
  String get nonogramTutorialOverlapMulti =>
      'Nhiều số cũng vậy: 3 3 cần ít nhất 7 ô (3 + 1 ô trống + 3), nên chỉ có 3 cách đặt. Tô các ô sáng ở cả 3 cách.';

  @override
  String get nonogramTutorialFullRow =>
      '8 trong 8 ô: cả hàng đều được tô. Kéo một đường qua cả hàng.';

  @override
  String get nonogramTutorialZeroRow =>
      '0 nghĩa là hàng đó không có ô nào được tô. Chuyển sang chế độ X.';

  @override
  String get nonogramTutorialMarkZeroRow =>
      'Đánh X cả hàng cuối. Dấu X rất có ích: chúng cho các cột biết chỗ nào khối không thể nằm.';

  @override
  String get nonogramTutorialOutOfReach =>
      'Giờ đến các cột. Cột 2 là một khối 3 ô và phải phủ 2 ô đã tô, nên chỉ có 2 cách đặt. Ô không bao giờ sáng là ô không với tới: đánh X, cột 7 cũng vậy.';

  @override
  String get nonogramTutorialBackToFill =>
      'Xem cột 3: cột này cần 7 ô. Chuyển lại sang chế độ tô.';

  @override
  String get nonogramTutorialExactSpace =>
      'Dấu X ở đáy chừa lại đúng 7 ô cho số 7, nên hãy tô hết. Cột 6 cũng vậy.';

  @override
  String get nonogramTutorialFinishTechniques =>
      'Đó là cách giải: làm hết những gì có thể ở các hàng, rồi sang các cột, rồi lặp lại. Giờ hãy tự hoàn thành cây nấm!';

  @override
  String get nonogramPlayHintNothingToFill =>
      'Mọi ô cần tô đều đã được tô. Hãy kiểm tra những ô tô thừa.';

  @override
  String get settingsSound => 'Âm thanh';

  @override
  String get settingsLicenses => 'Giấy phép';

  @override
  String get meMoreGames => 'Game khác của chauvb.dev';

  @override
  String get licensesTitle => 'Giấy phép';

  @override
  String get licensesLevelArtHeading => 'Màn chơi';

  @override
  String get licensesLevelArtIntro =>
      'Các màn chơi lấy từ những nguồn dưới đây. Các bộ icon được thu nhỏ, chuyển sang đen trắng và chỉnh sửa để màn nào cũng giải được; các bộ nonogram được dùng nguyên bản.';

  @override
  String get licensesFontHeading => 'Phông chữ';

  @override
  String get licensesSoftwareButton => 'Giấy phép phần mềm mã nguồn mở';

  @override
  String licensesBy(String author) {
    return 'Tác giả: $author';
  }

  @override
  String licensesLevelCount(int count) {
    return '$count màn';
  }

  @override
  String get adRewardNotReady =>
      'Quảng cáo chưa sẵn sàng. Vui lòng thử lại sau ít phút.';

  @override
  String get settingsAdPrivacy => 'Quyền riêng tư quảng cáo';

  @override
  String get ratingTitle => 'Bạn thấy Pixel Nonogram thế nào?';

  @override
  String get ratingMessage => 'Chạm vào số sao để đánh giá game nhé.';

  @override
  String get ratingLater => 'Để sau';

  @override
  String get ratingSubmit => 'Gửi';

  @override
  String get ratingThanks =>
      'Cảm ơn bạn đã góp ý! Chúng mình sẽ tiếp tục làm game tốt hơn.';

  @override
  String ratingStarLabel(int count) {
    return '$count sao';
  }

  @override
  String get settingsLanguage => 'Ngôn ngữ';

  @override
  String get settingsLanguageSystem => 'Theo ngôn ngữ của máy';

  @override
  String get premiumTitle => 'Chơi không quảng cáo';

  @override
  String get premiumBenefitNoAds => 'Không còn quảng cáo khi qua màn';

  @override
  String get premiumBenefitDaily =>
      'Mỗi lần điểm danh có thêm 2 gợi ý và 1 gậy phép';

  @override
  String premiumBuy(String price) {
    return 'Mua · $price';
  }

  @override
  String get premiumOneTime => 'Thanh toán một lần qua Google Play';

  @override
  String get premiumActiveTitle => 'Gói không quảng cáo đã kích hoạt';

  @override
  String get premiumActiveDaily =>
      'Điểm danh mỗi ngày để nhận 2 gợi ý và 1 gậy phép dùng trong ngày.';

  @override
  String get premiumPurchased => 'Cảm ơn bạn! Đã tắt quảng cáo khi qua màn.';

  @override
  String get premiumPending =>
      'Giao dịch đang chờ thanh toán. Gói sẽ tự kích hoạt khi thanh toán xong.';

  @override
  String get premiumFailed => 'Chưa mua được. Bạn thử lại nhé.';

  @override
  String get checkInTitle => 'Điểm danh hằng ngày';

  @override
  String get checkInAction => 'Điểm danh';

  @override
  String get checkInCheckedIn => 'Đã điểm danh!';

  @override
  String checkInReceived(String rewards) {
    return 'Bạn nhận được $rewards.';
  }

  @override
  String rewardHints(int count) {
    return '$count gợi ý';
  }

  @override
  String rewardWands(int count) {
    return '$count gậy phép';
  }

  @override
  String rewardTodayOnly(String reward) {
    return '$reward (dùng trong ngày)';
  }

  @override
  String get navHome => 'Chính';

  @override
  String get navMe => 'Tôi';

  @override
  String get meHelp => 'Trợ giúp';

  @override
  String get meMore => 'Khác';

  @override
  String get checkInTodayButton => 'Điểm danh hôm nay';

  @override
  String get checkInGiftToday => 'Hôm nay có quà!';

  @override
  String get checkInGiftCollect => 'Nhận';

  @override
  String get checkInGiftDouble => 'Nhận x2';

  @override
  String checkInStreakTitle(int count) {
    return 'Chuỗi $count ngày';
  }

  @override
  String checkInStreakDays(int count) {
    return '$count ngày';
  }

  @override
  String checkInStreakMakeUp(int missed, String days) {
    return 'Bù $missed ngày bỏ lỡ để nối chuỗi thành $days';
  }

  @override
  String get checkInStreakKeepGoing => 'Điểm danh mỗi ngày để giữ chuỗi';

  @override
  String get checkInStreakAllDone => 'Bạn đã nhận hết quà chuỗi tháng này!';

  @override
  String checkInStreakDaysLeft(int count) {
    return 'Còn $count ngày nữa có quà';
  }

  @override
  String get checkInLegendChecked => 'Đã điểm danh';

  @override
  String get checkInLegendMissed => 'Bỏ lỡ';

  @override
  String get checkInLegendFuture => 'Chưa tới';

  @override
  String checkInGiftStreak(int count) {
    return 'Quà chuỗi $count ngày';
  }

  @override
  String checkInMakeUpTitle(String date) {
    return 'Bù ngày $date?';
  }

  @override
  String get checkInMakeUpBody =>
      'Xem một quảng cáo ngắn để bù ngày này. Chuỗi điểm danh của bạn sẽ được nối lại.';

  @override
  String get checkInMakeUpWatch => 'Xem quảng cáo';

  @override
  String checkInMadeUp(String date) {
    return 'Đã bù ngày $date';
  }

  @override
  String dashboardDailyReminder(String rewards, String time) {
    return 'Bạn còn $rewards sẽ hết hạn sau $time. Dùng ngay để không lãng phí.';
  }

  @override
  String get premiumViewBenefits => 'Xem chi tiết quyền lợi';

  @override
  String get premiumBenefitsTitle => 'Quyền lợi gói';

  @override
  String get premiumBenefitsTagline =>
      'Mua một lần để gỡ quảng cáo khi qua màn và nhận quà hỗ trợ mỗi ngày, trọn đời trên tài khoản của bạn.';

  @override
  String get premiumBenefitsOneTime => 'một lần';

  @override
  String get premiumWhatYouGet => 'Bạn nhận được gì';

  @override
  String get premiumPerkNoAdsTitle => 'Gỡ quảng cáo khi qua màn';

  @override
  String get premiumPerkNoAdsBody =>
      'Không còn quảng cáo toàn màn hình giữa các màn chơi. Chơi liền mạch từ màn này sang màn khác.';

  @override
  String get premiumPerkDailyTitle => 'Quà điểm danh mỗi ngày';

  @override
  String get premiumPerkDailyBody =>
      'Mỗi lần điểm danh nhận thêm 2 gợi ý và 1 gậy phép dùng trong ngày, ngoài quà mốc thường lệ.';

  @override
  String get premiumItemsTitle => 'Vật phẩm hỗ trợ là gì';

  @override
  String get powerUpHintName => 'Gợi ý';

  @override
  String get powerUpHintTagline => 'Hé lộ một ô đúng mà bạn tự chọn';

  @override
  String get powerUpHintDesc =>
      'Bấm nút bóng đèn rồi chọn vị trí đang phân vân. App điền sẵn một ô chính xác (tô đen hoặc đánh dấu trống) để bạn gỡ bí.';

  @override
  String get powerUpWandName => 'Gậy phép';

  @override
  String get powerUpWandTagline => 'Giải trọn một hàng hoặc một cột';

  @override
  String get powerUpWandDesc =>
      'Bấm đũa phép để bật chế độ chọn, rồi chạm vào dãy số của một hàng hay cột. App hé lộ đáp án đúng của cả hàng hoặc cột đó. Mạnh hơn gợi ý một ô.';

  @override
  String get powerUpStatesTitle => 'Nhìn icon để biết loại lượt';

  @override
  String get powerUpStatesLead =>
      'Số ở góc nút là tổng lượt còn lại. Lượt có thời hạn sẽ làm icon chuyển màu vàng kèm đồng hồ nhỏ:';

  @override
  String get powerUpTimeLimited => 'Có thời hạn';

  @override
  String get powerUpTimeLimitedDesc =>
      'Icon vàng có đồng hồ. Là quà điểm danh mỗi ngày của gói. Hết hạn vào cuối ngày.';

  @override
  String get powerUpPermanent => 'Vô thời hạn';

  @override
  String get powerUpPermanentDesc =>
      'Icon thường với huy hiệu xanh. Là quà mốc và lượt tặng. Dùng mãi mãi.';

  @override
  String get powerUpSpendOrderTitle => 'App dùng lượt nào trước?';

  @override
  String get powerUpSpendOrderHeading => 'Ưu tiên tiêu lượt có thời hạn trước';

  @override
  String get powerUpSpendOrderBody =>
      'Lượt trong ngày hết hạn vào cuối ngày, nên gợi ý hay gậy phép sẽ trừ lượt trong ngày trước, chỉ dùng tới lượt vĩnh viễn khi lượt trong ngày đã hết. Không có gì bị lãng phí.';

  @override
  String get powerUpSpendDaily => 'Lượt trong ngày';

  @override
  String get powerUpSpendPermanent => 'Lượt vĩnh viễn';

  @override
  String get premiumBenefitsFootnote =>
      'Lượt trong ngày không cộng dồn sang hôm sau. Quà mốc điểm danh là lượt vĩnh viễn và cộng dồn bình thường.';

  @override
  String dashboardDailyReminderBoth(String hints, String wands) {
    return '$hints và $wands';
  }

  @override
  String get playClockPause => 'Tạm dừng đồng hồ';

  @override
  String get playClockResume => 'Tiếp tục';

  @override
  String get playClockPausedTitle => 'Đang tạm dừng';

  @override
  String get playClockPausedBody =>
      'Bàn chơi được che khi đồng hồ dừng. Đồng hồ cũng tự dừng khi bạn rời màn hoặc tắt app.';

  @override
  String get settingsShowClock => 'Hiện đồng hồ';

  @override
  String nonogramFinaleTitle(int total) {
    return 'Bạn đã giải hết $total màn!';
  }

  @override
  String get nonogramFinaleSubtitle => 'Bạn đã tô xong mọi bức tranh hiện có.';

  @override
  String nonogramFinaleCollectionCaption(int total) {
    return 'Bộ sưu tập $total bức tranh của bạn';
  }

  @override
  String nonogramFinaleTotalTime(String time) {
    return 'Tổng $time';
  }

  @override
  String nonogramFinaleBestTime(String time) {
    return 'Nhanh nhất $time';
  }

  @override
  String get nonogramFinaleComingSoonTitle => 'Màn mới đang được vẽ';

  @override
  String get nonogramFinaleComingSoonDesc =>
      'App sẽ cập nhật thêm màn trong các bản tới. Hãy cập nhật app khi có bản mới để chơi tiếp.';

  @override
  String get nonogramFinaleViewCollection => 'Xem bộ sưu tập';

  @override
  String get createTitle => 'Sáng tạo';

  @override
  String get createSubtitle => 'Tự vẽ màn và chia sẻ cho bạn bè';

  @override
  String get createNewLevel => 'Tạo màn mới';

  @override
  String get createScanQr => 'Quét QR';

  @override
  String createTabMine(int count) {
    return 'Của tôi ($count)';
  }

  @override
  String createTabReceived(int count) {
    return 'Nhận được ($count)';
  }

  @override
  String get createStatusDraft => 'Nháp';

  @override
  String get createStatusChecked => 'Đã kiểm tra';

  @override
  String get createStatusNew => 'Mới';

  @override
  String get createStatusPlaying => 'Đang chơi';

  @override
  String get createStatusSolved => 'Đã giải';

  @override
  String get createNoRewardsNote =>
      'Màn tự tạo không nhận thưởng và không tính vào tiến độ màn chính.';

  @override
  String get createEmptyMine => 'Chưa có màn nào. Bấm Tạo màn mới để vẽ.';

  @override
  String get createEmptyReceived =>
      'Chưa có màn nào. Quét QR của bạn bè để chơi màn của họ.';

  @override
  String createDeleteTitle(String title) {
    return 'Xoá \"$title\"?';
  }

  @override
  String get createDeleteBody =>
      'Màn sẽ bị xoá khỏi máy và không khôi phục được.';

  @override
  String get createDeleteAction => 'Xoá';

  @override
  String get createShareAction => 'Chia sẻ';

  @override
  String get createEditorNewTitle => 'Màn mới';

  @override
  String get createShrinkHint =>
      'Màn chơi sẽ tự co lại vừa với hình của bạn khi lưu.';

  @override
  String get createHideHint => 'Ẩn gợi ý';

  @override
  String get createDraftSaved => 'Đã lưu nháp';

  @override
  String get createSaveDraft => 'Lưu nháp';

  @override
  String get createToolPen => 'Bút';

  @override
  String get createClearAll => 'Xoá hết';

  @override
  String get createToolMove => 'Di chuyển';

  @override
  String get createUndo => 'Hoàn tác';

  @override
  String get createRedo => 'Làm lại';

  @override
  String get createCheckAction => 'Kiểm tra';

  @override
  String get createGuideAction => 'Hướng dẫn';

  @override
  String get createGuidePenTitle => 'Bút';

  @override
  String get createGuidePenBody =>
      'Chạm hoặc kéo để tô ô. Bắt đầu kéo từ một ô đã tô thì các ô đi qua sẽ được xoá.';

  @override
  String get createGuideMoveTitle => 'Di chuyển';

  @override
  String get createGuideMoveBody =>
      'Chọn bàn tay rồi kéo một ngón để dời lưới vẽ. Lúc nào cũng có thể kéo bằng hai ngón; chụm hoặc mở hai ngón để thu phóng.';

  @override
  String get createGuideEditTitle => 'Xoá hết, hoàn tác';

  @override
  String get createGuideEditBody =>
      'Cục tẩy xoá cả hình trong một bước. Hoàn tác lấy lại từng nét, kể cả sau khi xoá hết; Làm lại để đi tiếp.';

  @override
  String get createGuideNameTitle => 'Tên màn';

  @override
  String get createGuideNameBody =>
      'Chạm vào tên để đặt hoặc đổi tên màn và tên của bạn.';

  @override
  String get createGuideCheckTitle => 'Kiểm tra';

  @override
  String get createGuideCheckBody =>
      'Thử giải màn bằng suy luận hàng/cột. Ô nào bạn bè phải đoán sẽ có viền vàng: ghim sẵn vài ô hoặc sửa lại hình.';

  @override
  String get createGuideSaveTitle => 'Lưu và chia sẻ';

  @override
  String get createGuideSaveBody =>
      'Lưu nháp để vẽ tiếp lúc khác. Chia sẻ sẽ kiểm tra, lưu rồi tạo mã QR cho bạn bè quét. Màn tự co vừa hình khi lưu.';

  @override
  String get createCheckPassed => 'Giải được bằng suy luận. Sẵn sàng chia sẻ!';

  @override
  String get createGuessCheckTitle => 'Bạn bè sẽ phải đoán ở đây';

  @override
  String get createPinCells => 'Ghim ô';

  @override
  String get createChecking => 'Đang kiểm tra màn chơi';

  @override
  String get createCheckingDetail => 'Thử giải bằng suy luận hàng/cột';

  @override
  String get createEmptyCanvas => 'Hãy vẽ gì đó trước đã.';

  @override
  String createIssueTooSmall(int min) {
    return 'Hình cần rộng và cao ít nhất $min ô.';
  }

  @override
  String createIssueTooLarge(int max) {
    return 'Hình chỉ được tối đa $max × $max ô.';
  }

  @override
  String createGuessCount(int count) {
    return 'Còn $count ô phải đoán';
  }

  @override
  String get createGuessTitle => 'Chưa chia sẻ được: bạn bè sẽ phải đoán';

  @override
  String createGuessBody(int count) {
    return 'Các ô viền vàng không suy ra được từ gợi ý hàng/cột. Ghim sẵn $count ô cho người chơi rồi chia sẻ tiếp, hoặc quay lại sửa hình.';
  }

  @override
  String get createGuessLegend => 'Phải đoán';

  @override
  String get createPinLegend => 'Ô sẽ ghim';

  @override
  String get createPinAndContinue => 'Ghim và tiếp tục';

  @override
  String get createEditPicture => 'Sửa hình';

  @override
  String createPinLimit(int max) {
    return 'Màn này ghim tối đa $max ô.';
  }

  @override
  String get createCannotPin =>
      'Kể cả khi ghim ô, hình này vẫn cần đoán. Thử làm hình đơn giản hơn.';

  @override
  String get createLeaveTitle => 'Thoát mà không lưu?';

  @override
  String get createLeaveBody => 'Những thay đổi chưa lưu sẽ bị mất.';

  @override
  String get createLeaveAction => 'Thoát';

  @override
  String get createNameTitle => 'Đặt tên màn chơi';

  @override
  String get createNameDescription => 'Bạn bè sẽ thấy tên này khi quét QR.';

  @override
  String get createNameLevel => 'Tên màn chơi';

  @override
  String get createNameLevelHint => 'Ví dụ: Mèo nhà mình';

  @override
  String get createNameRequired => 'Bắt buộc';

  @override
  String get createNameMissing => 'Cần nhập tên để lưu';

  @override
  String get createNameAuthor => 'Tên của bạn';

  @override
  String get createNameAuthorHint => 'Không bắt buộc';

  @override
  String get createNameAuthorNote => 'Nhớ cho lần sau';

  @override
  String get createShareTitle => 'Chia sẻ màn';

  @override
  String get createShareSaved => 'Đã kiểm tra và lưu vào Màn của tôi';

  @override
  String createBy(String name) {
    return 'tạo bởi $name';
  }

  @override
  String get createShareHowTo =>
      'Bạn bè mở Pixel Nonogram › Sáng tạo › Quét QR để chơi. Có thể quét thẳng trên màn hình này hoặc từ ảnh đã lưu.';

  @override
  String get createSaveQrImage => 'Lưu ảnh QR';

  @override
  String get createQrSaved => 'Đã lưu ảnh QR vào thư viện ảnh';

  @override
  String get createQrSaveFailed =>
      'Không lưu được ảnh. Kiểm tra quyền truy cập ảnh trong Cài đặt.';

  @override
  String get createDone => 'Hoàn tất';

  @override
  String get createScanTitle => 'Quét QR màn chơi';

  @override
  String get createScanHint =>
      'Đưa mã QR màn chơi vào khung. Quét được cả mã đang hiện trên điện thoại khác.';

  @override
  String get createPickImage => 'Chọn ảnh QR từ thư viện';

  @override
  String get createFlash => 'Đèn flash';

  @override
  String get createScanNoCode => 'Không tìm thấy mã QR trong ảnh này.';

  @override
  String get createScanNotLevel => 'Mã QR này không phải màn Pixel Nonogram.';

  @override
  String get createScanUpdate => 'Màn này cần bản app mới hơn.';

  @override
  String get createScanBroken => 'Mã bị hỏng. Nhờ bạn của bạn chia sẻ lại.';

  @override
  String get createScanInvalid =>
      'Màn này không đúng luật nên không chơi được.';

  @override
  String get createScanOwn => 'Đây là màn của chính bạn.';

  @override
  String get createScanNoCamera =>
      'Không dùng được camera. Cho phép truy cập camera trong Cài đặt, hoặc chọn ảnh QR từ thư viện.';

  @override
  String createReceivedFrom(String name) {
    return '$name gửi bạn một màn';
  }

  @override
  String get createReceivedAnon => 'Bạn nhận được một màn';

  @override
  String get createAlreadyReceived => 'Bạn đã có màn này rồi.';

  @override
  String get createPlayNow => 'Chơi ngay';

  @override
  String get createLater => 'Để sau (đã lưu vào Nhận được)';

  @override
  String get createLevelGeneric => 'Màn tự tạo';

  @override
  String createLevelBy(String name) {
    return 'Của $name';
  }

  @override
  String get createSolvedMessage => 'Tuyệt! Bạn đã giải xong màn tự tạo này.';

  @override
  String get createBackToHub => 'Về Sáng tạo';
}
